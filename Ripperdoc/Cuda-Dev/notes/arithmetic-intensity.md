---
title: FLOPs and arithmetic intensity
source: "[[Cuda Dev Notes]]"
aliases: [FLOPs per element, FLOP/s, operational intensity, AI, ridge point]
tags: [cuda, hpc, ripperdoc, level-3, performance-model]
level: 3
status: learning
arch: all (peak numbers are RTX 3060, sm_86)
created: 2026-11-30
updated: 2026-11-30
related: ["[[bytes-moved]]", "[[roofline]]", "[[littles-law]]"]
sources: [Williams et al. "Roofline" (2009), PMPP ch. 5]
---

# FLOPs and arithmetic intensity

## Summary
A FLOP is one floating-point operation (an add, a multiply). Arithmetic intensity (AI) is FLOPs per byte moved. Comparing AI with the GPU's ridge point tells you whether memory or math limits the kernel.

> **Analogy:** a kitchen. Bytes are groceries delivered, FLOPs are cooking steps, and AI is cooking steps per bag. Unwrapping a sandwich (low AI) leaves the chef waiting for deliveries. A 40-step dish per bag (high AI) leaves the delivery truck waiting for the chef.

## Hardware view
```
DRAM --360 GB/s--> SMs --12.7 TFLOP/s--> results
      memory limit        compute limit
```
- **FLOPs** = an amount of work. **FLOP/s** = a speed.
- Peak FP32 on the 3060 = 3584 lanes × 2 (FMA) × 1.777 GHz ≈ 12.7 TFLOP/s.
- Ridge point = 12.7e12 ÷ 360e9 ≈ **35 FLOP/B**.

## Key formulas
- `AI = FLOPs/elem ÷ bytes/elem` (bytes from [[bytes-moved]])
- AI < ridge: memory-bound, `time = total bytes / peak BW`
- AI > ridge: compute-bound, `time = total FLOPs / peak FLOP/s`
- **ideal time** = total bytes moved / peak memory bandwidth

| Operation                    | FLOPs                                          |
| ---------------------------- | ---------------------------------------------- |
| `a + b`, `a - b`, `a * b`    | 1                                              |
| `fma(a, b, c)` = `a*b + c`   | 2 (one instruction)                            |
| Index math (`row * w + col`) | 0 (integer)                                    |
| Load, store, copy            | 0                                              |
| `exp`, `sqrt`, divide        | cost several operations; count them separately |

## How to use it
1. Count the float operations in the line of code.
2. Get bytes per element.
3. Divide, then compare with 35.

| Kernel (`float`) | FLOPs | Bytes | AI | Bound on the 3060 |
|---|---|---|---|---|
| Copy `y[i] = x[i]` | 0 | 8 | 0 | memory |
| Scale in place `x[i] *= s` | 1 | 8 | 0.125 | memory |
| SAXPY | 2 | 12 | 0.17 | memory |
| Dot product | 2 | 8 | 0.25 | memory |
| SAXPY in `half` | 2 | 6 | 0.33 | memory |
| Degree-10 polynomial in place (10 FMAs) | 20 | 8 | 2.5 | memory |
| 200 FMAs per element in place | 400 | 8 | 50 | compute |

**Worked:** the 200-FMA kernel, n = 10⁸
```
AI         = 400 / 8 = 50 FLOP/B  > 35  → compute-bound
total      = 400 × 1e8 = 4e10 FLOP
ideal time = 4e10 / 12.7e12 = 3.15 ms
(memory alone: 8e8 B / 360e9 = 2.22 ms, so the math is the slower part)
```

**Reuse raises AI:** n × n GEMM does `2n³` FLOPs on `3n²` floats (`12n²` B), so with perfect reuse AI = n / 6. For n = 1024 that's about 171, compute-bound. A naive GEMM that reloads from DRAM gets nowhere near it.

## In the profiler
`ncu` Speed of Light: high memory throughput % with low compute % fits low AI. The roofline chart plots AI on the x-axis and FLOP/s on the y-axis.

## Pitfalls
- FLOPs vs FLOP/s: amount vs speed.
- Counting integer index math as FLOPs.
- Forgetting an FMA is 2 FLOPs.
- AI gives the *best case*. Uncoalesced access moves extra bytes and lowers the real AI.
- High AI doesn't guarantee peak FLOP/s (no FMA pairs, divergence, dependencies).

## Check yourself
> [!question]- `y[i] = a*x[i]*x[i] + b`, `float`, not in place. FLOPs, bytes, AI, bound?
> 2 multiplies + 1 add = **3 FLOPs**. Read `x` + write `y` = **8 B**. AI = **0.375**, memory-bound.

> [!question]- A GPU has 1000 GB/s and 60 TFLOP/s. Ridge point, and what bounds a kernel with AI = 50?
> 60e12 / 1000e9 = **60 FLOP/B**. 50 < 60, so **memory-bound** (on the 3060 it would be compute-bound).
