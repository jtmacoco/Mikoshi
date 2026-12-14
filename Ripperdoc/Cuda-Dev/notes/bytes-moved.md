---
title: Bytes moved
source: "[[Cuda Dev Notes]]"
aliases: [bytes per element, total bytes, memory traffic, useful bytes]
tags: [cuda, hpc, ripperdoc, level-2, performance-model]
level: 2
status: learning
arch: all (bandwidth numbers are RTX 3060, sm_86)
created: 2026-11-30
updated: 2026-11-30
related: ["[[arithmetic-intensity]]", "[[roofline]]", "[[littles-law]]", "[[grid-sizing]]"]
sources: [Williams et al. "Roofline" (2009), PMPP ch. 5]
---

# Bytes moved

## Summary
How much data a kernel moves to and from DRAM. It's the first step of any estimate: for a memory-bound kernel, total bytes ÷ bandwidth is the best possible time.

> **Analogy:** moving house. Bytes per element is the boxes per room, `n` is the number of rooms, and bandwidth is how many boxes the truck carries per second.

## Hardware view
```
DRAM (360 GB/s) <--> L2 (3 MB) <--> L1 / SM <--> registers
       ^ count the traffic that crosses here
```
Data that's already in a cache or register doesn't cross the DRAM link again.

## Key formulas
- `bytes/elem = (elements read + elements written) × sizeof(type)`
- `total bytes = bytes/elem × n`
- `GB = bytes / 1e9` (decimal, the same unit as 360 GB/s; GiB is 2³⁰ ≈ 1.074e9)
- `ideal time = total bytes / peak BW` (if memory-bound)

`n` is the number of elements processed: the length of a vector, or `rows × cols` for a matrix.

| Type | Bytes |
|---|---|
| `double` | 8 |
| `float`, `int` | 4 |
| `half` | 2 |
| `char` | 1 |

## How to use it
1. Read the line of code and circle every global array access.
2. Count reads and writes. `y += ...` is a read **and** a write.
3. Multiply by the type size, then by `n`.
4. Check the exponent by adding powers of ten.

| Kernel (`float`) | Reads | Writes | Bytes/elem |
|---|---|---|---|
| Fill `y[i] = 0` | 0 | 1 | 4 |
| Copy `y[i] = x[i]` | 1 | 1 | 8 |
| Scale in place `x[i] *= s` | 1 | 1 | 8 |
| Dot product `sum += x[i]*y[i]` | 2 | 0 (sum stays in a register) | 8 |
| SAXPY `y[i] = a*x[i] + y[i]` | 2 | 1 | 12 |
| SAXPY in `half` | 2 | 1 | 6 |
| 3-point stencil (input reused from cache) | 1 | 1 | 8 |

**Worked:** copy of a 4000 × 5000 `float` image
```
n          = 4000 × 5000 = 2e7
bytes/elem = 2 × 4 = 8
total      = 8 × 2e7 = 1.6e8 B = 0.16 GB
ideal time = 0.16 / 360 = 0.44 ms
```

## In the profiler
`ncu` memory tables show the bytes actually read and written at DRAM. Compare with your count. Much more than expected means the hardware moved bytes you didn't use.

## Pitfalls
- 10× exponent slip: 12 B × 1.34e8 written as 16.08 GB, not 1.61 GB (01-saxpy).
- Mixing bytes with elements: multiplying by `sizeof` twice (like `d.bytes` in 02 case 3).
- Counting launched threads as `n`. Guarded extra threads move nothing.
- Counting scalar arguments (`a` in SAXPY). They cost no per-element DRAM traffic.
- Confusing this with [[littles-law]]. That one is bytes in flight *at one moment* and has no `n`.

## Check yourself
> [!question]- `y[i] = x[i] * x[i] + z[i]`, `float`, n = 10⁹. Bytes per element and total GB?
> `x[i]` is one load (it's reused from a register), plus `z[i]`, plus writing `y[i]`: 3 × 4 = **12 B**, total **12 GB**.

> [!question]- Why is the 3-point stencil 8 B and not 16 B?
> Each input is loaded from DRAM once and reused by its neighbours from cache: 1 read + 1 write.

## Example
$$
h = 8197 \ w=16392 \\
\text{compute:}\ c=a+b \\
\text{bytes moved} = (\text{num array reads} + \text{num array writes}) * h * w * \text{bytes per element}\\
= (2+1) *4* h*w \\
= 1,612,382,688 bytes \\
= 1.61 GB
$$
