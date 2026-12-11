---
title: Scanner Debrief
source: "[[Scanner]]"
tags: [ripperdoc, icebreaker, jacked-in]
created: 2026-12-05
status: active
---

## Description

Review this before each scan. It's built from the [[Mikoshi/Ripperdoc/Scanner/Quiz#Review Queue|Review Queue]], most-missed first. Each entry has the pattern, the clue you missed, and a short self-check problem.

Built from: [[2026-12-10 Scanner Quiz]] · [[2026-12-09 Scanner Quiz]] · [[2026-12-08 Scanner Quiz]]

## Notes

### Heap vs sort: top k with k ≪ n → heap
Missed: 2026-12-05 · ✅ 2026-12-06 · 🟡 2026-12-08 · 🟡 2026-12-09 · 🟡 2026-12-10 (0 of 2) · Level 2

- **Pattern:** heap / top K
- **Clue you missed:** "the **10** most-played" out of **5 × 10⁶**. When k is tiny next to n, keep a min-heap of size k. If a new item beats the heap's smallest, swap it in.
- **Confusable:** sorting works, but it orders all n items to keep only k. That's O(n log n) where the heap is O(n log k). In an interview, sort is the "works but worse" answer.
- **Watch out:** on 2026-12-10 you picked heap, but your reasons were "no order" and "n log n is slow". Neither one names the small k. Say it out loud: **"top k, k ≪ n → heap of size k, O(n log k)."**

> [!question]- Self-check
> 5 × 10⁶ server response times. Return the 50 slowest.
> **Answer:** heap: top k with k ≪ n, so a min-heap of size 50.

### Missed: many range queries → prefix sum
Missed: 2026-12-10 · Level 2

- **Pattern:** prefix sum
- **Clue you missed:** `q ≤ 10⁵` questions of the form "sum from i to j". A loop per question is O(n·q). Build `pre[]` once, and each question becomes `pre[j+1] − pre[i]` in O(1).
- **Confusable:** negatives rule out a sliding window, but they don't point to prefix sum. Prefix sum works the same with or without them. The deciding clue is *many* range questions.

> [!question]- Self-check
> A game logs score changes per round. Players ask 10⁵ times "how many points between round a and round b?"
> **Answer:** prefix sum: many range-sum queries → O(1) each after O(n) setup.

### Missed: "gets stuck in a loop" + O(1) space → fast & slow
Missed: 2026-12-10 · Level 2

- **Pattern:** fast & slow pointers (Floyd's cycle detection)
- **Clue you missed:** each value decides the next one ("replace the number with…"), and the question is whether it ends or loops forever, in O(1) space. That's a hidden linked list, so run a slow and a fast pointer.
- **Confusable:** a hash set of seen values also works, but it uses O(n) space. "Few variables" rules it out.

> [!question]- Self-check
> An array of n + 1 numbers in 1..n, where each value points to an index. Find the repeated number without changing the array, in O(1) space.
> **Answer:** fast & slow: value → index makes a linked list, and the duplicate is where the cycle starts.

### Tree DFS vs BFS: "per layer" → BFS
Missed: 2026-12-10 · Level 2

- **Pattern:** tree BFS (level order)
- **Clue you missed:** "for each layer" or "per level" means a queue, processed one level at a time. You described BFS as "layer by layer" yourself, then picked DFS.
- **Confusable:** DFS is for answers built from subtrees (height, diameter, path sums). A right-first DFS can fake level order, but it's a trick, not the natural fit.

> [!question]- Self-check
> A binary tree. Return the average value of the nodes on each level.
> **Answer:** BFS: "each level" → a queue, one level at a time.

### Clue left off: "longest substring" → contiguous → window
Missed: 2026-12-09 · ✅ 2026-12-10 (1 of 2) · Level 1

- **Pattern:** sliding window
- **Clue you missed:** you picked the right odd one out but gave no reason. "Longest **substring**" means contiguous plus longest, so it's a window.
- **Confusable:** that window uses a hash set for the characters inside it, which made it blend in with the hash problems. The *main* pattern is the window. The set is just a helper.

> [!question]- Self-check
> Longest stretch of a playlist with no song repeated. `n ≤ 10⁵`.
> **Answer:** sliding window: contiguous + "no repeats" (set inside the window).

### Parked

### Cleared
- 2026-12-09 · Two pointers vs sliding window
- 2026-12-09 · Hash set vs two pointers: "in order" ≠ sorted
- 2026-12-09 · Missed: `n ≤ 5 000` → O(n²) is fine
- 2026-12-08 · Stack: give the clue (most recent / nesting)
- 2026-12-08 · Missed: sorted + pairs + O(1) space → two pointers

## Links

- ⬆ [[Scanner]]
- [[Mikoshi/Ripperdoc/Scanner/Quiz|Quiz]] · [[Pattern Codex]]
