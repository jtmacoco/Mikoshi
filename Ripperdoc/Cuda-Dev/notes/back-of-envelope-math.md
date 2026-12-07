---
title: Back-of-envelope math (worked examples)
source: "[[Cuda Dev Notes]]"
aliases:
  - perf estimate
  - ideal time
  - sector math
  - prediction math
  - envelope math
tags:
  - cuda
  - hpc
  - ripperdoc
  - level-2
  - performance-model
level: 2
status: learning
arch: ll (numbers are RTX 3060, sm_86 360 GB/s, 12.7 TFLOP/s FP32)
created: 2026-12-06
updated: 2026-12-06
related:
  - "[[bytes-moved]]"
  - "[[arithmetic-intensity]]"
  - "[[roofline]]"
  - "[[memory-coalescing]]"
  - "[[grid-sizing]]"
sources:
  - CUDA C++ Best Practices Guide §Performance Metrics and §Coalesced Access
  - PMPP ch. 5–6
---

# Back-of-envelope math (worked examples)

## Summary
This note puts all the prediction math on one page: how many bytes a kernel moves, whether it's memory-bound, the fastest time it could run, and how much a bad access pattern slows it down. Every step is plain arithmetic. Each concept has its own note: [[bytes-moved]], [[arithmetic-intensity]], [[roofline]] and [[memory-coalescing]].

## Hardware view
The 3060 numbers you need:

| Thing | Value |
|---|---|
| Peak DRAM bandwidth | 360 GB/s = 360 × 10⁹ B/s |
| Peak FP32 | 12.7 TFLOP/s |
| Ridge point | 12.7e12 / 360e9 ≈ **35 FLOP/B** |
| Warp | 32 threads, numbered **x first** |
| Sector | 32 B = 8 floats |
| A simple coalesced kernel usually hits | ~90% of peak BW (SAXPY measured 91.9%) |

## Key formulas

| # | Step | Formula |
|---|---|---|
| 1 | Bytes per element | (arrays read + arrays written) × sizeof(type) |
| 2 | Total bytes | bytes/elem × n |
| 3 | Arithmetic intensity | FLOPs/elem ÷ bytes/elem |
| 4 | Bound | AI < 35 → memory-bound; AI > 35 → compute-bound |
| 5 | Ideal time (memory-bound) | **total bytes ÷ peak BW** |
| 6 | Realistic time | ideal ÷ ~0.9 |
| 7 | Sectors per warp | 4-step recipe (below) |
| 8 | Efficiency | bytes used ÷ bytes moved = (32 × 4) ÷ (sectors × 32) |
| 9 | Strided time | realistic time × (moved ÷ used), as a worst case |

## Interactive walkthrough

Pick a kernel and a block shape, then press Play to watch warp 0 run through steps 7–9 one lane at a time.

```html-embed
Mikoshi/Ripperdoc/Cuda-Dev/notes/Assets/warp-sector-walkthrough.html
760
```

---

## How to use it

### Example 1: SAXPY, steps 1–6
`y[i] = a * x[i] + y[i]`, n = 2²⁷ + 13 = 134,217,741 floats.

1. **Bytes/elem:** read `x` (4) + read `y` (4) + write `y` (4) = **12 B**
2. **Total:** 12 × 134,217,741 = 1,610,612,892 B ≈ **1.61 GB**
   - Sanity check: 12 ≈ 10¹ and n ≈ 10⁸, so the total ≈ 10⁹ = GB. 16.1 GB would be off by 10×.
3. **AI:** 2 FLOPs (mul + add) ÷ 12 B = **0.17 FLOP/B**
4. **Bound:** 0.17 ≪ 35, so it's **memory-bound**
5. **Ideal:** 1.61e9 ÷ 360e9 = 0.00447 s = **4.47 ms**
6. **Realistic:** 4.47 ÷ 0.9 ≈ 5.0 ms (measured: 4.87 ms at 91.9%)

### Example 2: matrix add A (x → col), steps 1–6
`c = a + b`, h = 8197, w = 16392 → n = h × w = 134,365,224.

1. **Bytes/elem:** read a + read b + write c = 3 × 4 = **12 B**
2. **Total:** 12 × 134,365,224 ≈ **1.612 GB**
3. **AI:** 1 add ÷ 12 B = **0.083 FLOP/B**
4. **Bound:** memory
5. **Ideal:** 1.612e9 ÷ 360e9 = **4.48 ms**
6. **Realistic:** 4.48 ÷ 0.92 ≈ **4.9 ms**

### Example 3: counting sectors, step 7 (the 4-step recipe)
**First find warp 0's shape.** A warp is the first 32 threads in x-first order:

```
block 32×8 → warp 0 = 32 x × 1 y     block 16×16 → warp 0 = 16 x × 2 y
  y=0: x 0..31                         y=0: x 0..15
                                       y=1: x 0..15
```
Warp width = min(blockDim.x, 32); warp height = 32 ÷ width.

Then, for each lane:
1. **lane → threadIdx** (x, y)
2. **threadIdx → (row, col)** using *this kernel's* mapping
3. **(row, col) → byte address:** (row × w + col) × 4
4. **byte → sector:** byte ÷ 32, rounded down. Count the distinct sectors.

**A, block 16×16** (row = y, col = x):

| lane | (x, y) | (row, col) | byte | sector |
|---|---|---|---|---|
| 0 | (0, 0) | (0, 0) | 0 | 0 |
| 8 | (8, 0) | (0, 8) | 32 | 1 |
| 15 | (15, 0) | (0, 15) | 60 | 1 |
| 16 | (0, 1) | (1, 0) | 65,568 | 2049 |
| 24 | (8, 1) | (1, 8) | 65,600 | 2050 |

→ Two rows × 2 sectors = **4 sectors**, so 128 B moved for 128 B used: **100%**.

**B, block 16×16** (row = x, col = y):

| lane | (x, y) | (row, col) | byte | sector |
|---|---|---|---|---|
| 0 | (0, 0) | (0, 0) | 0 | 0 |
| 1 | (1, 0) | (1, 0) | 65,568 | 2049 |
| 15 | (15, 0) | (15, 0) | 983,520 | 30,735 |
| 16 | (0, 1) | (0, 1) | 4 | 0 ← shares lane 0's sector |

→ 16 rows, each holding cols 0–1 in one sector, gives **16 sectors**. Moved 16 × 32 = 512 B, used 128 B: **25%**.

### Example 4: efficiency → time, steps 8–9
B at 16×16: efficiency 25%, so the penalty is moved ÷ used = 512 ÷ 128 = **× 4**.
Time ≈ 4.9 ms × 4 ≈ **19.6 ms**.

This is a worst case. Neighbouring warps (the next 16×16 block's warps, for example) touch the other floats in the same sectors, and if those sectors are still in L2 they aren't refetched from DRAM. The measured time can come in under the estimate. That gap is stretch goal 1 in 03.

### Unit cheat sheet
- GB = 10⁹ B (not 2³⁰). GB/s = 10⁹ B/s.
- s → ms: × 1000. So bytes ÷ (GB/s × 1e9) × 1000 = ms.
- Achieved GB/s = useful bytes ÷ time. % of peak = achieved ÷ 360.
- Size grids in **elements**, never bytes (`d.bytes` = 4n).

## In the profiler
- `ncu` → Memory Workload Analysis: **sectors/request** (4 = perfect for 4 B loads, 32 = worst case) and DRAM throughput as % of peak.
- "Uncoalesced global accesses" rule in the Source Counters section points at the line.
- Compare *useful* GB/s (from the harness) with the DRAM bytes `ncu` reports. The ratio is the measured penalty.
- (`ncu` needs counter permission on this machine: ERR_NVGPUCTRPERM.)

## Pitfalls
- **Exponent slips:** wrote 16.08 GB for 1.61 GB in 01-saxpy. Sanity-check the power of ten.
- **Forgetting step 5:** ideal time = total bytes ÷ peak BW (forgotten twice: 01-saxpy, 03).
- **Assuming a warp is a 32-wide line:** at 16×16 it's 16 × 2; at 1×256 it's 1 × 32. Always draw warp 0 first.
- **Reusing the wrong mapping:** in 03 you used A's (x → col) mapping on B. Re-read which index x selects.
- **Stopping at "it's strided":** give the full chain: mapping → stride (w × 4 B) → sectors → efficiency → time.
- **Bytes vs elements** in grid sizing (02 case 3).
- **Taking the strided estimate as exact:** caches can reuse sectors across warps, so treat it as an upper bound.

## Check yourself

> [!question]- Kernel B (x → row), block **8×32**, w = 16392. Sectors per warp, efficiency, rough time?
> Warp 0 = 8 x × 4 y → rows 0–7, cols 0–3. Each row's cols 0–3 (16 B) sit in one sector → **8 sectors**.
> Moved 8 × 32 = 256 B, used 128 B → **50%**, penalty × 2 → ≈ 4.9 × 2 ≈ **9.8 ms** (worst case).

> [!question]- `c[i] = s * a[i]` on a 4096×4096 float matrix. Bytes, AI, ideal time?
> Bytes/elem = 4 (read a) + 4 (write c) = 8 B. n = 16,777,216 → 134,217,728 B ≈ **0.134 GB**.
> AI = 1 FLOP ÷ 8 B = **0.125** → memory-bound. Ideal = 0.134e9 ÷ 360e9 ≈ **0.37 ms**.

## Links
- ⬆ [[Cuda Dev Notes]]
