---
title: Scanner Debrief
source: "[[Scanner]]"
tags: [ripperdoc, icebreaker, jacked-in]
created: 2026-12-05
status: active
---

## Description

Review this before each scan. It's built from the [[Mikoshi/Ripperdoc/Scanner/Quiz#Review Queue|Review Queue]], most-missed first. Each entry has the pattern, the clue you missed, and a short self-check problem.

Built from: [[2026-12-09 Scanner Quiz]] · [[2026-12-08 Scanner Quiz]] · [[2026-12-07 Scanner Quiz]]

## Notes

### Heap vs sort: top k with k ≪ n → heap
Missed: 2026-12-05 · ✅ 2026-12-06 · 🟡 2026-12-08 · 🟡 2026-12-09 (0 of 2) · Level 2

- **Pattern:** heap / top K
- **Clue you missed:** "the **20** most-played" out of **2 × 10⁶**. When k is tiny next to n, keep a min-heap of size k. If a new item beats the heap's smallest, swap it in.
- **Confusable:** sorting works, but it orders all n items to keep only k. That's O(n log n) where the heap is O(n log k). In an interview, sort is the "works but worse" answer.
- **Watch out:** you've picked sort 2 sessions in a row. If you see "top/k most/k nearest" and k is small, say heap before you think about sorting.

> [!question]- Self-check
> 5 × 10⁶ server response times. Return the 50 slowest.
> **Answer:** heap: top k with k ≪ n, so a min-heap of size 50.

### Clue left off: "longest substring" → contiguous → window
Missed: 2026-12-09 · Level 1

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
