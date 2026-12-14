---
title: Cuda Dev Progress
source: "[[Cuda Dev]]"
tags: [ripperdoc, jacked-in]
created: 2026-10-25
---

# Progress

## About me
<!-- Fill this in once, or leave it blank and the tutor will ask on the first session. -->
- C/C++ experience: comfortable overall; weak on templates. Has written Makefiles but adapts old ones rather than writing from scratch.
- GPU / parallel programming experience: prior projects in CUDA (most), OpenMP, MPI; simple GLSL shaders.
- Goals: job optimizing ML models with CUDA (NVIDIA ideal; AMD or other chip/ML-perf companies too). Emphasize ML kernels, profiling, interview-style reasoning.
- Session style: ~1 hour, may stop early. Tutor should keep progress.md current at natural stopping points (after each step/quiz), so an abrupt stop loses nothing.

## Environment
<!-- The tutor fills this in on the first session. -->
- GPU(s): 1× NVIDIA GeForce RTX 3060 (GA106, Ampere), 12 GB GDDR6, 28 SMs, 3584 FP32 lanes
- Compute capability: sm_86
- CUDA toolkit / driver: CUDA 13.4 (nvcc V13.4.92), driver 615.71.09, host g++ 16.2.1
- Peak memory bandwidth: spec 360 GB/s (192-bit × 15 Gbps), measured ___ GB/s (to be measured in Level 3 copy-kernel exercise)
- Peak throughput (spec, computed at 1777 MHz boost): FP32 12.7 TFLOP/s; FP16 tensor ~51 TFLOP/s dense (FP16 accum), ~25 TFLOP/s (FP32 accum, GeForce half rate). Max SM clock reported 2130 MHz, so real clocks may run higher than boost spec.
- Interconnect: PCIe 4.0 x16 (~32 GB/s theoretical per direction), single GPU, no NVLink
- Tools: compute-sanitizer [x] ncu [x] nsys [x] cuda-gdb [x] MPI [x] (mpirun) Slurm [ ]
- Where I run: local Arch Linux desktop (Hyprland); GPU also drives the display, so desktop apps (Firefox, etc.) share it. Close heavy GPU apps before benchmarking.

## Current level
Level 2: Memory access and 2D work. Level 1 cleared on 2026-11-27: 01-saxpy (91.9% BW) and 02-error-checking pass review, and all Level 1 concepts are at 3. On `Gigs/03-matrix-add`: kernels pass + memcheck clean (12-14); B-vs-prediction gap and block sweep next, then the transpose ladder.

## Weak spots
- Roofline / back-of-envelope: bytes/AI now right unaided (12-01), but forgot ideal time = bytes / BW twice. Core interview skill.
- Memory coalescing / counting sectors: didn't spot `threadIdx.x` mapped to row (Q1); 12-01 couldn't turn "sectors per warp" into steps, mixed up A/B mappings. Use the 4-step recipe in [[memory-coalescing]].
- When shared memory helps: suggested tiling for a no-reuse elementwise kernel; missed that the blur benefits (Q1 follow-up).
- Occupancy calculation: couldn't work out blocks/SM from regs, smem, threads (Q2).
- Complete answers: 11-27 quiz had 3 partials from missing scope/reasons, not wrong ideas. Practice stating which/how much/why.
- Units in grid sizing: in case 3, counted `d.bytes`-based grid as n threads (it's 4n). Watch bytes vs elements.

## Concept tracker
Rating: 1 = can't do it without help, 2 = shaky, 3 = OK with docs, 4 = solid, 5 = could teach it.

| Concept | Level | Rating | Last practiced | Last tested | Notes |
|---|---|---|---|---|---|
| Grid sizing (ceil-div) & bounds checks | 1 | 3 | 2026-12-14 | 2026-11-27 | 11-27 quiz Q3 (bytes vs elements in memcpy): spotted bug, no scope; follow-up first bad index 262144 ✓. 02 case 3: said bytes-sized grid launches n threads (4n), fixed after hint; case 2: computed thread (232, blk 3) → i=1000 unaided. Missed truncating grid (Q1) and OOB `in[i]` in last block (Q3). 01-saxpy: derived ceil-div after level-1 hint, wrote guard unprompted; fuzzy on *why* the -1. 2026-11-24 quiz: Q1 partial (right expr, no count, thought unguarded threads sit idle), Q3 correct (`<=` off-by-one, `n/256+1` extra block at n=1024) [[grid-sizing]] |
| Error checking (launch + sync) | 1 | 3 | 2026-11-27 | 2026-11-27 | 11-27 quiz: Q1 partial (said "a check between launches", only 1 of 2 ways; follow-up ✓ GetLastError can't see execution errors), Q5 partial (all 4 tool matches right, no reasoning). 02: wrote GetLastError + Sync after all 8 launches (after shape shown); used per-launch sync to pin case 3 on kernel B; explained config errors → GetLastError, runtime → sync. Raised on practice, confirm by quiz. Didn't flag missing checks in Q1. 2026-11-24 quiz: Q2 partial (thought bad launch crashes; didn't know GetLastError vs sync), Q4 partial (knew memcpy wasn't the bug; couldn't name compute-sanitizer / sync-after-launch / CUDA_LAUNCH_BLOCKING to locate it) |
| Async launches & host-device sync | 1 | 3 | 2026-11-27 | 2026-11-27 | 11-27 quiz Q4 ✓: sticky (illegal address kills context) vs non-sticky (rejected launch) explained fully. Q1a ✓ async queueing → error at later memcpy. 02: read -12345 = D2H memcpy failed (error from earlier kernel) ✓; still predicted "no device sync" as case 3 bug. Q4/Q5: said "threads not synced" for host-GPU wait; described `__syncthreads` (block) right but not `cudaDeviceSynchronize` (CPU waits for all prior GPU work); picked the right one for Q4 |
| compute-sanitizer (memcheck / initcheck) | 1 | 3 | 2026-11-27 | 2026-11-27 | 11-27 quiz Q3 partial: right tool (initcheck), didn't say what it reports. 02: read memcheck report (kernel, line, thread/block, bytes past alloc) and initcheck. Mistake: matched addresses across runs (must be same run, same tool) |
| CUDA_CHECK macro (preprocessor) | 1 | 3 | 2026-11-27 | 2026-11-27 | 11-27 quiz Q2 ✓: spotted wrapped void launch, missing do/while (redefinition + if/else), #call; missed missing exit. 02: missing `;`, didn't know `#arg`, called `CUDA_CHECK()` empty, wrapped void kernel launch, put Sync inside macro. do/while(0) + single eval right unprompted |
| 2D indexing (x → contiguous dim) | 2 | 2 | 2026-12-14 | 2026-11-08 | 03 (12-14): wrote both mappings (A x→col, B x→row) + row*w+col unaided, all edge sizes PASS. Mapped row from threadIdx.x went unnoticed (Q1) |
| Memory coalescing | 2 | 1 | 2026-12-01 | 2026-11-08 | Q1. 01-saxpy: 1D idx coalesced correctly (trivial case, not yet 2D). 03 (12-01): understood warps + coalescing in words but couldn't turn README sector questions into steps; needed worked example (A 32×8 = 4 sectors, help level 4). On B: kept A's mapping (thread 1 → (0,1), should be (1,0)) and wrote float index 33 [[memory-coalescing]] [[back-of-envelope-math]] |
| When shared memory helps (data reuse) | 2 | 1 | – | 2026-11-08 | Proposed smem for elementwise; missed blur (Q1 follow-up) |
| Warps / SIMT / divergence | 3 | 2 | – | 2026-11-08 | Warp definition right; didn't explain divergence (Q5) |
| Occupancy & its limiters | 3 | 2 | 2026-11-21 | 2026-11-08 | Couldn't compute (Q2). 01-saxpy sweep: knew 16-block cap limits tpb=32, but couldn't turn it into occupancy %; re-explained min-over-limits method (help level 2). 2026-11-21: computed tpb 64/256/1024 correctly unaided, incl. round-down for 1024 and seeing thread cap take over at 256 [[occupancy]] |
| Roofline / arithmetic intensity | 3 | 1 | 2026-12-01 | 2026-11-08 | Couldn't compute for SAXPY (Q4). 01-saxpy: got 12 B/elem right, slipped 10× on total (16.08 GB vs 1.61), needed "show me" for time = bytes / BW. 03-matrix-add (11-30): asked for the bytes formula, 1e9 and what n is. 12-01: bytes/AI/bound rows right unaided; asked for ideal-time formula again (level 2), then got 4.48 ms ✓ [[roofline]] [[bytes-moved]] [[arithmetic-intensity]] [[back-of-envelope-math]] |
| Little's law / latency hiding | 3 | 2 | 2026-11-21 | 2026-11-21 | Sweep: said warps needed "for computation" (partial); then named float4 as the ILP lever ✓ but called it "like quantization" ✗ [[littles-law]] |
| Vectorized loads (float4) vs quantization | 3 | 2 | 2026-11-21 | 2026-11-21 | Confused float4 (same bytes, wider loads) with quantization (fewer bytes) [[littles-law]] |
| __syncthreads placement | 4 | 2 | – | 2026-11-08 | Spotted sync-in-branch; missed sync after smem load (Q3) |

## Performance records
Best result per kernel. % of peak is against the bound named in the exercise README.

| Kernel | Exercise | Best time | Throughput | % of peak | vs library | Date |
|---|---|---|---|---|---|---|
| Matrix add A (x→col, 16×16) | 03-matrix-add | 4.878 ms | 330.5 GB/s | 91.8% BW | – | 2026-12-14 |
| SAXPY (naive, 256 tpb) | 01-saxpy | 4.868 ms | 330.9 GB/s | 91.9% BW | – | 2026-11-20 |

## Mistakes to revisit
Specific mistakes and misconceptions. Mark `[x]` when resolved (two correct quiz answers).
- [ ] 2026-11-08, placement Q1: thought shared memory speeds up any kernel → it only helps when global data is reused (blur, transpose, GEMM), not elementwise ops
- [ ] 2026-11-08, placement Q1: didn't notice `row = ...threadIdx.x` in row-major 2D kernel → threadIdx.x must index the contiguous (column) dimension for coalescing
- [ ] 2026-11-08, placement Q1: missed `grid(width/16, ...)` truncation → use `(width + 15) / 16` plus in-kernel bounds check (1/2: correct in 2026-11-24 quiz Q3)
- [ ] 2026-11-08, placement Q2: couldn't compute occupancy → blocks/SM = min over threads, regs, smem(+1 KB reserved), block slots
- [ ] 2026-11-08, placement Q3: missed `__syncthreads()` between smem load and first tree step; missed OOB `in[i]` → pad with identity
- [ ] 2026-11-08, placement Q4: couldn't do roofline math → bytes/elem, FLOPs/elem, AI vs ridge (35 FLOP/B on 3060), time = bytes / BW
- [ ] 2026-11-20, 01-saxpy prediction: 12 B × 1.34e8 written as 16.08 GB (10× off) → 1.61 GB; sanity-check exponent (1e1 × 1e8 = 1e9 = GB)
- [ ] 2026-11-20, 01-saxpy prediction: didn't know ideal time formula → memory-bound: time = total bytes / peak BW (1.61e9 / 360e9 = 4.47 ms)
- [ ] 2026-11-21, 01-saxpy sweep: explained occupancy need as "threads to handle the computation" → for memory-bound kernels warps are needed to keep enough *loads in flight* to hide DRAM latency (Little's law: bytes in flight = BW × latency ≈ 180 KB on 3060, ~6.4 KB/SM)
- [ ] 2026-11-21, 01-saxpy follow-up: called float4 "like quantization" → float4 = same bytes in fewer, wider loads (more in flight); quantization = fewer bytes per value
- [ ] 2026-11-24, quiz Q1c: thought threads without an `i < n` guard sit idle → they run the body and read/write past the allocation (UB: often silent, can corrupt neighbours, sometimes illegal address)
- [ ] 2026-11-24, quiz Q2b: thought an invalid launch (2048 tpb) crashes → launch is rejected, kernel never runs, program continues and prints garbage silently
- [ ] (1/2: ✓ 11-27 quiz Q1 follow-up) 2026-11-24, quiz Q2c/Q4b: didn't know the two post-launch checks → `cudaGetLastError()` = launch/config errors (immediate); `cudaDeviceSynchronize()` = execution errors (async, e.g. illegal address)
- [ ] 2026-11-24, quiz Q4c: couldn't say how to find the real source of an error reported at `cudaMemcpy` → compute-sanitizer (line via -lineinfo), sync+check after each launch, `CUDA_LAUNCH_BLOCKING=1`; illegal access is sticky
- [ ] 2026-11-24, quiz Q4a/Q5: conflated thread sync with host-device sync → `__syncthreads` = threads of one block wait at a barrier; `cudaDeviceSynchronize` = CPU waits for all queued GPU work
- [ ] (1/2: ✓ 11-27 quiz Q2) 2026-11-26, 02 macro: wrapped a kernel launch in `CUDA_CHECK(kernel<<<>>>())` → launches return `void`; check with `CUDA_CHECK(cudaGetLastError())` then `CUDA_CHECK(cudaDeviceSynchronize())` on separate lines
- [ ] 2026-11-26, 02 macro: put `cudaDeviceSynchronize()` inside the generic CUDA_CHECK → the macro wraps one call; a sync in it would serialize every malloc/memcpy
- [ ] 2026-11-26, 02 macro: didn't know stringizing → `#param` turns a macro argument into a string literal (only works on parameters)
- [ ] 2026-11-26, 02 compiler error: "expected ;" at a macro call site → the bug is inside the macro expansion, not that line
- [ ] (1/2: ✓ 11-27 quiz Q3 follow-up) 2026-11-26, 02 case 3: `(d.bytes + t - 1) / t` read as n threads → d.bytes = 4n, so 4n threads; size grids in elements, not bytes
- [ ] 2026-11-26, 02 case 4: compared sanitizer address with pointers printed in a plain run → device addresses shift between runs/tools; print under the same tool, same run
- [ ] 2026-11-26, 02 predictions: expected invalid arch (case 5) to report an error and missing upload (case 4) to crash → both silent without checks; uninit reads and small overruns never fault
- [ ] 2026-11-27, 02 case 3 fix: kept bytes-sized grid, relied on guard → a guard hides an oversized grid (correct output, wasted threads); fix the grid AND guard
- [ ] 2026-11-27, 02 case 6 fix: shrank blockDim to fit oversized smem → size dynamic smem to what the kernel uses; extra smem/block cuts blocks/SM
- [ ] 2026-11-27, 02 cases 1/6: picked 1000 and 100 threads/block → use multiples of 32 (partial last warp wastes lanes)
- [ ] 2026-11-27, 02 README: called launch-config errors "compiler" errors → they compile fine; runtime rejects the launch, seen via cudaGetLastError
- [ ] 2026-11-27, 02 case 3 proof: credited memcheck alone for finding the broken kernel → per-launch sync localizes *which launch* (error at sync after B); sanitizer gives line + cause
- [ ] 2026-11-30, 03-matrix-add: asked if bytes moved is Little's law → bytes moved = total traffic (bytes/elem × n); Little's law = bytes in flight at once (BW × latency), no n
- [ ] 2026-12-01, 03 predictions: forgot ideal time formula again (2nd time) → memory-bound: time = total bytes / peak BW
- [ ] 2026-12-01, 03 sector count: couldn't start "distinct sectors per warp" → recipe: warp's thread range → (row,col) via kernel mapping → row*w+col ×4 → /32, count distinct
- [ ] 2026-12-01, 03 kernel B: used A's mapping (x → col) for B; float index 33 for (0,1) → re-read which index x selects; one row down = +w floats
- [ ] 2026-11-27, quiz Q1b: gave only "add a check between launches" → must be sync+check per launch; second way: compute-sanitizer / CUDA_LAUNCH_BLOCKING=1
- [ ] 2026-11-27, quiz Q2: missed that the macro never exits → print + exit(EXIT_FAILURE), else code runs on bad state
- [ ] 2026-11-27, quiz Q3/Q5: answers right but incomplete (no affected range, no tool output, no reasons) → always state scope + why (interview habit)
- [ ] 2026-11-08, placement Q5: didn't explain warp divergence → different paths within a warp are serialized (masked lanes); cost ~ sum of both paths

## Quiz log
| Date | Topic | Score | Missed concepts |
|---|---|---|---|
| 2026-11-27 | Error checking (L1) | 2/5 (3 partial) | locating async errors (2nd way), memcpy bytes scope, giving reasons |
| 2026-11-24 | Grid sizing + error checking (L1) | 1/5 (4 partial) | error checking (launch vs sync), locating async errors, unguarded-thread behavior, cudaDeviceSynchronize |
| 2026-11-08 | Placement (L1–L4) | 1/5 (2 partial, 3 wrong) | coalescing, smem reuse, grid sizing, occupancy, roofline, sync after load, divergence |

## Session log
<!-- The tutor adds an entry here at the end of each session. Newest first. -->
### 2026-12-14: Gigs/03-matrix-add (kernels)
- Status: in-progress. Both kernels + both grids written unaided (B grid flips w/h correctly); all edge sizes PASS; memcheck 0 errors
- Highest help level: 1 (how to read the stub's `invalid argument` at main.cu:103 → GetLastError → launch config → grid(0,0))
- Struggled with: asked what the stub error meant (expected output of the unfinished stub; same idea as 11-24 "invalid launch is silent, not a crash")
- Performance 16×16: A 4.878 ms, 330.5 GB/s (91.8%) vs predicted 4.9 ✓; B 9.745 ms, 165.5 GB/s (46%) vs predicted 19.6 → 2× faster than sector math says. Open: user to explain the gap (don't tell; hint: neighbouring warps reuse the same sectors → L1/L2)
- Style nits for review: stale `// TODO` comments on grid lines
- Next: explain B gap, block sweep (32×8, 256×1, 1×256) with `make run BLOCK=...`, fill results table, compare with predictions, then review
### 2026-12-06: Gigs/03-matrix-add (predictions, in progress)
- Status: in-progress. B 256×1 = 32 sectors ✓ (mapping right; left out the stride → sector step, w×4 B apart). A at 16×16 ≈ 4.9 ms ✓ (4.48 / 0.92). B 16×16 warp = 16 rows × 2 cols → 16 sectors, ¼ used ✓ unaided once warp shape shown
- Highest help level: 1 (split "A/B time" row into sub-questions; showed 16×16 warp shape)
- Struggled with: didn't know how to start the time-prediction row (two estimates in one question)
- B 16×16 ≈ 19.6 ms ✓ (4.9 × 4)
- Sector table for all 4 shapes ✓ unaided, incl. 1×256 flip (A strided 32/⅛, B coalesced 4/100%). Clicked: warp shape × mapping decides coalescing
- Notes written: [[back-of-envelope-math]] (all prediction math + worked examples) + animation notes/Assets/warp-sector-walkthrough.html
- README row 5: B half right; claimed block shape never changes A (contradicts own 1×256 table: A strided 32/⅛). Time row had only 4.48 (ideal), B missing
- Fixed: row 4 ✓; row 5 ✓ incl. general rule "A changes only if blockDim.x < 8". Slip: B fraction formula used blockDim.x instead of min(blockDim.x, 32) (gives 1/64 at 256×1)
- 1×256 times ✓ unaided (A 39 ms = 4.9 × 8, B 4.9 ms). **Predictions complete**
- Next: stub `make run` (note error + where caught), write both kernels + grids, `make run`, `make check`, block sweep, then kernels + grids, `make run`
### 2026-12-03: Gigs/03-matrix-add (predictions, in progress)
- Status: in-progress. Re-explained what the sector rows ask + A 32×8 = 4 (already worked 12-01). B 32×8 table done: mapping right (x → row, stride 16392 floats), sectors right, 32 sectors / 1024 B / 12.5% ✓
- Slips: byte typos (64468 for 65568, 13136 for 131136); first answer was A's table because the screen cut off the question (not a misconception). Phrased "32 threads share one" for "each thread its own sector"
- Next: README row B 256×1 (find warp 0 first), rows 4–5, then kernels + grids, `make run`
### 2026-12-01: Gigs/03-matrix-add (predictions)
- Status: in-progress (session ended at wrap-up). Prediction rows 1–4 done (12 B, 1.61 GB, AI 0.083, memory-bound, 4.48 ms ✓). Sector rows not done
- Highest help level: 4 (worked example for sector counting: A, 32×8 → 4 sectors)
- Struggled with: ideal-time formula (asked again); translating the sector questions into steps; B table: thread 1 written as (0,1) with index 33 (A's mapping, wrong index)
- Notes written: [[memory-coalescing]] (4-step recipe, coalesced + strided w=4 example, warp membership for 16×16)
- Next: redo B table (threads 0,1,2,31, w=16392) → row 2; row 3 (B 256×1: find warp 0 first); rows 4–5; then write kernels + grids, `make run`
### 2026-11-30: Gigs/03-matrix-add (assigned)
- Status: in-progress, not started (predictions first)
- Harness verified with a scratch solution: target reachable (A ≥306 GB/s at 16×16), stub fails with "invalid argument" at the GetLastError check, memcheck clean. `ncu` fails with ERR_NVGPUCTRPERM (counter permission, needs root; not changed)
- Highest help level: 2 (bytes moved formula, 1e9, n = h × w)
- Struggled with: asked if byte counting is Little's law
- Notes written: [[bytes-moved]], [[arithmetic-intensity]]
- Next: fill the README prediction table, write both kernels + grids, `make run`, `make check`, block-shape sweep
### 2026-11-27: Gigs/02-error-checking (in progress)
- Status: **done**. Passes review (0 critical/major). Optional leftovers: Makefile case5 hardcodes sm_86 (not $(ARCH)), binary still named _sm90; case 5 Tool cell says "compiler/makefile"
- Highest help level: 2 (case 5: suggested $(ARCH), explained no kernel image / PTX)
- Review findings: critical 0, major 2, minor 2, style 1. Major: case 3 kept byte-sized grid (4n threads, hidden by switching to guarded kernel); case 6 shrank block to 100 threads + stages 10 instead of sizing smem to 2*threads floats (8 KB for 800 B used → smem-limited occupancy). Minor: block sizes 1000/100 not multiples of 32; Makefile hardcodes sm_86 and keeps errlab_sm90 name. Style: case 4 FIX comment says "allocating" (it's copying)
- README table errors: put exit code in Error message column; credited "compiler/makefile" for cases 1 and 5 (it was cudaGetLastError at runtime); called case 4 initcheck "out of bounds" (it's uninitialized read). Fix column + case 3 proof empty
- Fix round: both majors fixed (case 3 grid from n + guard; case 6 smem = 2*threads floats); case 1 → 256. All PASS, memcheck + initcheck 0 errors → **code passes review (0 critical/major)**. Left: case 6 threads = 257 (not multiple of 32 again), unused `stages` warning, Makefile still hardcodes sm_86. README: error column still exit codes, case 4 tool changed to cudaGetLastError (wrong; initcheck), case 5/6 tool wrong, Fix column + case 3 proof empty
- Final round: case 6 → 256 threads, `stages` removed, Fix column + error messages filled. Case 3 proof (in chat): partial; named kernel B + both causes, credited memcheck alone; missed that the per-launch syncs localized it (line 109 = sync after B, A's sync clean). Pattern: sync → which launch, sanitizer → which line/why
- Quiz (error checking): 2/5, 3 partial (all follow-ups ✓). Macro 2→3, async/host sync 2→3; error checking stays 3. Level 1 cleared
- Next: Level 2 gig: matrix add / 2D indexing + coalescing (weak: 2D indexing 1, coalescing 1), then transpose ladder. Optional: 02 stretch 2 (KERNEL_CHECK + -DDEBUG_SYNC)
### 2026-11-26: Gigs/02-error-checking (in progress)
- Status: steps 1–4 done; step 5 (fixes) not started. User stopped at wrap-up
- Performance: n/a (no perf target)
- Review findings: none yet (review after fixes)
- Highest help level: 3-ish (for: macro mechanics; gave target shape of the two post-launch CUDA_CHECK lines with a blank)
- Predictions: behavior 4/6 (predicted crash for 4, error for 5; all were silent). Causes: 1, 2, 5 right; 3 guessed kernel B ✓; 4 said missing malloc (was missing memcpy of b); 6 said "sync streams" ✗. Read garbage clues right (0 = kernel never ran, -12345 = D2H memcpy failed)
- Struggled with: macro syntax: missing `;` after exit, `#` stringizing, called `CUDA_CHECK()` empty, tried wrapping a `void` kernel launch in CUDA_CHECK, put `cudaDeviceSynchronize()` inside the macro (conflated generic wrapper with post-launch check). Couldn't read "expected ;" pointing at macro call site at first
- Got comfortable with: do/while(0) and single evaluation unprompted; once shown the shape, wrote GetLastError + Sync after all 8 launches correctly
- Step 4 done: all six diagnosed. Read memcheck (case 2) and initcheck (case 4) reports; computed thread (232, block 3) → i=1000 unaided ✓; said "no error because just wrong results" (right; added: HW only faults on unmapped/illegal, not small overruns or uninit reads). Case 4: matched initcheck address to d.b, but first compared pointers from a non-sanitizer run (addresses shift between runs/tools). Case 3: said kernel B launches n threads (it's 4n; d.bytes = 4n), got it after pointer to line 47; named unguarded kernel as 2nd bug ✓. Case 6: 64 KB > 48 KB default dynamic smem ✓ unaided
- Next: (1) remove leftover debug `printf("%p %p\n", d.a, d.b)` in case4. (2) README table: fill "Error message", "Reported at line", "Tool" columns + case 3 proof (sync after each launch → line 109 = kernel B; memcheck). (3) Step 5: fix all six with // FIX: (case 5 fix is in Makefile; case 6 size smem to 2*threads floats), all PASS, memcheck + initcheck clean. (4) Tutor review. (5) Quiz error checking + macros to confirm rating 3 → Level 2
### 2026-11-24: quiz (grid sizing + error checking)
- Status: quiz done; session in progress
- Highest help level: n/a (quiz, no hints)
- Result: 1/5 correct, 4 partial. Grid sizing 2→3; error checking stays 2; new concept "async launches & host-device sync" at 2
- Got comfortable with: ceil-div expression and counts (follow-up n=1000/128 ✓), spotting `<=` off-by-one, 1024 tpb limit, compute-sanitizer as the OOB catcher
- Struggled with: what unguarded threads do; invalid launch fails silently (not a crash); GetLastError vs sync; locating an error reported at a later call
- Set up `Gigs/02-error-checking/` (not started; user will do it another session). Six planted-bug cases; user writes CUDA_CHECK in `check.cuh`, adds post-launch checks, locates bugs with memcheck/initcheck/CUDA_LAUNCH_BLOCKING, fixes. Tutor verified each bug behaves as intended (planted bugs are in `cases.cu`; read it before reviewing)
- Next: start `Gigs/02-error-checking/` (fill prediction table first). Pass + error checking ≥3 → Level 2 (matrix add, transpose ladder)
### 2026-11-21: Gigs/01-saxpy, block-size sweep
- Status: stretch 1 done; stretches 2–4 open
- Highest help level: 1 (occupancy rows done unaided after confirming 64)
- Performance: sweep by min time: 32 → 266 GB/s, 64–512 → 330–337 GB/s, 1024 → 326 GB/s. Medians noisy (display shares GPU)
- Got comfortable with: occupancy min-over-limits incl. round-down at 1024; predictions for 32 ("in between") and 1024 ("same") both right
- Struggled with: *why* memory-bound kernels need occupancy (said computation, not latency hiding / bytes in flight)
- Also: explained float4 (help level 2, demo kernel in scratchpad, not SAXPY); user hasn't used float4 before. Clarified float4 ≠ quantization
- Next session plan: (1) `/quiz` on grid sizing + error checking (both at 2; need ≥3 to leave Level 1). (2) Pass → new gig for Level 2 (matrix add, then transpose ladder). Still below 3 → small Level 1 variation gig targeting the weak one (e.g. error-checking/launch-failure gig). (3) float4 stretch is optional, user may do it anytime
### 2026-11-20: Gigs/01-saxpy (in progress)
- Status: core done, passes review (0 critical/major); stretch goals open
- Highest help level: 5 ("show me") for roofline ideal-time calc; level 1 for ceil-div
- Performance: 4.868 ms, 330.9 GB/s (91.9%) vs target ≥306 GB/s ✓
- Got comfortable with: memory-bound call; 12 B/elem; global index + bounds guard written unprompted; ceil-div after one hint
- Struggled with: power-of-ten slip on total bytes; ideal time formula; "% of peak" row filled with total bytes (1.61 GB)
- Review findings: critical 0, major 0, minor 1 (int index overflows past 2³¹ elements), style 1 (stale TODO comments)
- Notes written: [[grid-sizing]], [[roofline]], [[occupancy]]
- Next: **resume mid-sweep.** User predicted tpb=32 is slower (16-block cap) ✓. Worked tpb=32 → 33% occupancy for them; user still owes occupancy for tpb=64, 256, 1024 (1024: only 1 block fits) + prediction of whether ⅓ occupancy → ⅓ bandwidth. Then run the sweep, fill README results table, then Level 2 transpose
### 2026-11-08: setup + placement check (Gigs/01-saxpy assigned)
- Status: done (session); `Gigs/01-saxpy` not started
- Did: environment check recorded; About me filled; 5-question placement quiz (1/5) → placed at Level 1; created `Gigs/01-saxpy/`; exercises now live in `Gigs/` (CLAUDE.md updated)
- Highest help level: n/a (quiz; full worked answers given for Q2 occupancy and Q4 roofline after "I don't know")
- Performance: –
- Got comfortable with: warp = 32 threads executing together; sync inside divergent branch is a bug
- Struggled with: roofline math, occupancy calc, coalescing in 2D, when smem helps (see Mistakes)
- Review findings: –
- Next: start next session by offering a quick quiz on roofline + coalescing (just explained) or going straight into the exercise. **`Gigs/01-saxpy/` is set up but not started** (harness verified: builds, stub fails with "invalid argument" at the cudaGetLastError() check). Next session: user fills the README prediction table, writes kernel + launch config, then `make run`/`make check`/`make profile`. Target ≥306 GB/s (85% of 360). After that: Level 2 transpose ladder.
