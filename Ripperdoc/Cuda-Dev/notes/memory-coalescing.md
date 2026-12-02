---
title: Memory coalescing
source: "[[Cuda Dev Notes]]"
aliases: [coalescing, coalesced access, sectors per request, counting sectors, strided access]
tags: [cuda, hpc, ripperdoc, level-2, memory]
level: 2
status: learning
arch: all (32 B sectors, 128 B cache lines on every arch since Maxwell)
created: 2026-12-01
updated: 2026-12-01
related: ["[[bytes-moved]]", "[[roofline]]", "[[grid-sizing]]", "[[littles-law]]"]
sources: [CUDA C++ Best Practices Guide §Coalesced Access to Global Memory, CUDA C++ Programming Guide §Device Memory Accesses, PMPP ch. 6]
---

# Memory coalescing

## Summary
When a warp runs a load, the hardware gathers all 32 thread addresses and fetches every **32 B sector** that contains at least one of them. **Coalesced** means neighbouring threads read neighbouring addresses, so the warp touches as few sectors as possible and every fetched byte gets used. A strided pattern makes the hardware move many bytes the kernel throws away, and for a memory-bound kernel the slowdown is roughly that waste ratio.

## Hardware view
- **A warp is 32 threads with consecutive linear id**, where `id = threadIdx.x + threadIdx.y * blockDim.x` and `warp = id / 32`. Threads are numbered x first.
- **A sector is 32 B, which holds 8 floats.** It's the smallest unit DRAM/L2 hands to L1. Four sectors make a 128 B cache line.
- **Efficiency = bytes used ÷ bytes moved = (32 × 4 B) ÷ (sectors × 32 B)** for a 4-byte load.

```
memory (floats):  | f0 .. f7 | f8 .. f15 | f16 .. f23 | f24 .. f31 | ...
sector:           |    0     |     1     |     2      |     3      | ...
                  <-------------- one 128 B cache line ------------>
```

| Sectors per warp (4 B loads) | Bytes moved | Efficiency |
|---|---|---|
| 4 (best possible) | 128 B | 100% |
| 8 | 256 B | 50% |
| 16 | 512 B | 25% |
| 32 (worst: every thread in its own sector) | 1024 B | 12.5% |

## How to count sectors: the 4-step recipe

1. **Pick one warp.** Write down its `threadIdx.x` and `threadIdx.y` range.
2. **Threads → `(row, col)`** using *this kernel's* mapping. Check which index x selects.
3. **`(row, col)` → address:** float index = `row * w + col`; byte address = float index × 4.
4. **Count sectors:** sector = byte address / 32 (round down). Count the distinct values.

Then ask: **bytes used (128) vs bytes moved (sectors × 32)?**

---

### Example 1: coalesced (x → column, block 32×8)

Mapping: `col = blockIdx.x*blockDim.x + threadIdx.x`, `row = blockIdx.y*blockDim.y + threadIdx.y`.

**Step 1.** Warp 0 of block (0,0): `threadIdx.x = 0..31`, `threadIdx.y = 0`.

**Step 2–4.**

| thread x | (row, col) | float index | byte addr | sector |
|---|---|---|---|---|
| 0 | (0, 0) | 0 | 0 | 0 |
| 1 | (0, 1) | 1 | 4 | 0 |
| 7 | (0, 7) | 7 | 28 | 0 |
| 8 | (0, 8) | 8 | 32 | 1 |
| 31 | (0, 31) | 31 | 124 | 3 |

**Result: 4 sectors.** 128 B used, 128 B moved, so 100%. The addresses are contiguous because x walks along a row, and row-major rows are contiguous in memory.

---

### Example 2: strided (x → row, block 32×8, tiny width `w = 4`)

Mapping: `row = blockIdx.x*blockDim.x + threadIdx.x`, `col = blockIdx.y*blockDim.y + threadIdx.y`. **x now picks the row**, so neighbouring threads are a whole row (`w` floats) apart.

**Step 1.** Same warp: `threadIdx.x = 0..31`, `threadIdx.y = 0`.

**Step 2–4.** Thread x reads `(row = x, col = 0)`, so its float index is `x * 4 + 0`.

| thread x | (row, col) | float index | byte addr | sector |
|---|---|---|---|---|
| 0 | (0, 0) | 0 | 0 | 0 |
| 1 | (1, 0) | 4 | 16 | 0 |
| 2 | (2, 0) | 8 | 32 | 1 |
| 3 | (3, 0) | 12 | 48 | 1 |
| 31 | (31, 0) | 124 | 496 | 15 |

**Result: 16 sectors.** 128 B used, 512 B moved, so 25%. Two threads share each sector because the stride (16 B) is half a sector.

> **Your turn:** redo this table with a realistic width, e.g. `w = 16392`. How far apart (in bytes) are neighbouring threads now? Can any two share a 32 B sector?

---

### Example 3: which threads form a warp (block 16×16)

The block shape decides who shares a warp, and that changes step 1.

`id = threadIdx.x + threadIdx.y * 16`, warp 0 = ids 0..31:

| id | threadIdx.x | threadIdx.y |
|---|---|---|
| 0..15 | 0..15 | 0 |
| 16..31 | 0..15 | 1 |

So warp 0 is **two half-rows of 16 threads**, not one row of 32. Run steps 2–4 on both halves. Each half is contiguous in memory, but the two halves are `w` floats apart.

> **Your turn:** what is warp 0 for a `256×1` block? For a `1×256` block?

## In the profiler
- `ncu` → **Memory Workload Analysis**: look for the "uncoalesced global accesses" rule.
- **Sectors per request:** `l1tex__t_sectors_pipe_lsu_mem_global_op_ld.sum / l1tex__t_requests_pipe_lsu_mem_global_op_ld.sum`. That's 4 for perfectly coalesced 4-byte loads and up to 32 when fully strided.
- **DRAM throughput vs useful GB/s:** if DRAM is busy but useful GB/s is low, the hardware is moving bytes you don't use.
- On this machine `ncu` counters need root (ERR_NVGPUCTRPERM). Until then, compare useful GB/s with the sector math.

## Pitfalls
- **Mapping `threadIdx.x` to the row** of a row-major array makes the access strided. Make x select the contiguous dimension (the column). *(2026-11-08 placement Q1)*
- **Reusing the other kernel's mapping** while counting. Re-read which index x selects before step 2. *(2026-12-01, `03-matrix-add` B: wrote thread 1 as (0, 1) instead of (1, 0))*
- **Forgetting the `× w`** in `row * w + col`. One row down is `w` floats, not 1.
- **Caches can hide part of the waste.** Other warps may reuse sectors already in L1/L2, so a measured slowdown can be smaller than the sector ratio.
- Older material (Fermi/Kepler era) talks about 128 B "transactions". On modern GPUs, count 32 B sectors.

## Check yourself
> [!question]- Each thread `i` of a warp reads `a[2*i]` (FP32, aligned). How many sectors, and what efficiency?
> Byte addresses 0, 8, 16, …, 248, so sectors 0..7 = **8 sectors**. 128 B used ÷ 256 B moved = **50%**.

> [!question]- Each thread `i` reads one `float4` at `a4[i]` (16 B each, aligned). How many sectors, and what efficiency?
> 32 × 16 B = 512 B contiguous, so **16 sectors**. All 512 B are used, so **100%**. More sectors isn't bad when every byte is used.
