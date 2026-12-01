---
title: 03 Matrix Add
source: "[[Cuda Dev]]"
tags: [cuda, level-2, exercise]
level: 2
status: in-progress
created: 2026-11-30
---

# 03 · Matrix Add

## Spec
Compute `c = a + b` on the GPU for row-major FP32 matrices with `h` rows and `w` columns. Element `(row, col)` is at `row * w + col`.

Write it **twice**. Only the mapping from threads to elements differs:

| Kernel | Global x index selects | Global y index selects |
|---|---|---|
| A: `add_x_col` | column | row |
| B: `add_x_row` | row | column |

In `kernel.cu` you write both kernel bodies and both `grid` sizes. The harness passes in the block shape.

- Benchmark: **h = 8197, w = 16392** (neither is a multiple of 16; each row starts on a 32 B sector boundary)
- Also tested: 1×1, 1 row, 1 column, and non-square sizes, so swapped or truncated grids will fail
- Don't edit `main.cu`

Run `make run` once before you write anything. The stub launches a `0 × 0` grid. Note the error and where it's caught.

## Concepts exercised
- 2D grids, row-major indexing
- **Coalescing** (weak spot)
- **Roofline math** (weak spot)
- **Grid sizing** in two dimensions

## Before you code: predict
Use 32 threads per warp (threads are numbered along x first) and 32 B sectors.

|                                                          | Your prediction                                                                |
| -------------------------------------------------------- | ------------------------------------------------------------------------------ |
| Bytes moved per element, and total (GB)                  | 12 bytes moved per element,total bytes: 0.537460896, total bytes moved:1.61 GB |
| FLOPs per element, arithmetic intensity                  | 1, 1/12 or 0.08                                                                |
| Bound (memory / compute / latency)?                      | memory                                                                         |
| Ideal time (ms)                                          |                                                                                |
| A, block 32×8: distinct sectors one warp reads from `a`  |                                                                                |
| B, block 32×8: distinct sectors one warp reads from `a`  |                                                                                |
| B, block 256×1: distinct sectors one warp reads from `a` |                                                                                |
| A time (ms) and B time (ms) at 16×16                     |                                                                                |
| Does block shape change A? Change B? Why?                |                                                                                |

## Performance target (the math)

> [!note]- Open after predicting
>
> | Quantity | Per element | Total (n = 134,365,224) |
> |---|---|---|
> | Bytes: read `a`, read `b`, write `c` | 12 B | **1.612 GB** |
> | FLOPs: 1 add | 1 | 0.134 GFLOP |
> | Arithmetic intensity | 1 / 12 = **0.083 FLOP/B** | |
>
> - Ridge is about 35 FLOP/B, so this is far into the **memory-bound** side.
> - Ideal time: 1.612 GB ÷ 360 GB/s = **4.48 ms**.
> - **Target for A at 16×16: ≥ 306 GB/s (85%), about 5.27 ms or less.**
> - B has no target. Explain its time: bytes it makes the memory system move ÷ bytes it uses.

## Build & run
```bash
make run                        # tests + benchmark, 16x16 blocks
make run BLOCK=256x1            # other block shapes
make check                      # memcheck on the edge-case sizes
make ptxas                      # registers per thread
make profile K=row BLOCK=256x1  # ncu (needs counter permission, see below)
```

The harness prints *useful* GB/s: 12 B per element, however much the hardware really moved.

`ncu` currently stops with `ERR_NVGPUCTRPERM` on this machine. It needs root to enable. The tutor won't change it without asking.

## Block shapes to measure
Predict each row before you run it: `16x16`, `32x8`, `256x1`, `1x256`.

## Stretch goals
1. Why isn't B's slowdown exactly the sector ratio? Compare 16×16, 32×8 and 256×1, and think about which other warps touch the same sectors.
2. Rewrite A as a 1D kernel over `w * h` elements. Faster, slower or the same? When would the 2D version be worth it?
3. Explain why shared memory would not help here, and name a kernel where it would.

## Results
| Version | Block | Time (ms) | GB/s (useful) | % of 360 GB/s | Notes |
|---|---|---|---|---|---|
| A `add_x_col` | 16×16 | | | | |
| B `add_x_row` | 16×16 | | | | |
| A | 32×8 | | | | |
| B | 32×8 | | | | |
| A | 256×1 | | | | |
| B | 256×1 | | | | |
| A | 1×256 | | | | |
| B | 1×256 | | | | |
