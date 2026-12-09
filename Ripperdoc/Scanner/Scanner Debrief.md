---
title: Scanner Debrief
source: "[[Scanner]]"
tags: [ripperdoc, icebreaker, jacked-in]
created: 2026-12-05
status: active
---

## Description

Review this before each scan. It's built from the [[Mikoshi/Ripperdoc/Scanner/Quiz#Review Queue|Review Queue]], most-missed first. Each entry has the pattern, the clue you missed, and a short self-check problem.

Built from: [[2026-12-08 Scanner Quiz]] · [[2026-12-07 Scanner Quiz]] · [[2026-12-06 Scanner Quiz]]

## Notes

### Two pointers vs sliding window
Missed: 2026-12-05 · ✅ 2026-12-06 · 2026-12-07 (reset) · ✅ 2026-12-08 (1 of 2)

- **Pattern:** sliding window
- **Clue you missed:** a **contiguous** run plus a limit ("at most 2 different codes") or a target ("fewest consecutive stops with sum ≥ D"). Longest/shortest + contiguous means window.
- **Confusable:** two pointers is for **sorted** data or comparing from both ends. A window's two indices move the same direction to hold a contiguous range.
- **Watch out:** on 2026-12-07 you gave the window's reasoning ("consecutive", "add up as we go") and then said two pointers. If you said "consecutive", say *sliding window*.

> [!question]- Self-check
> Shortest stretch of a sensor's readings (all positive) whose sum is at least `S`. `n ≤ 10⁵`, unsorted.
> **Answer:** sliding window: contiguous + positive values, so growing only adds.

### Heap vs sort: k closest → heap (⚡ Preview)
Missed: 2026-12-05 · ✅ 2026-12-06 · 🟡 2026-12-08 (reset, 0 of 2) · Level 2

- **Pattern:** heap / top K
- **Clue you missed:** "the **k** nearest" with k ≈ 5 and n up to 10⁶. Keep a heap of size k and evict the worst.
- **Confusable:** sorting works but sorts all n items to keep only 5. That's O(n log n) where the heap is O(n log k). If k is tiny compared to n, sorting is the "works but worse" answer.

> [!question]- Self-check
> 10⁶ product ratings. Return the 10 highest-rated products.
> **Answer:** heap: top k with k ≪ n, so a min-heap of size 10.

### Hash set vs two pointers: "in order" ≠ sorted
Missed: 2026-12-07 · ✅ 2026-12-08 (1 of 2)

- **Pattern:** hash set
- **Clue you missed:** "shows up a **second time**" = seen before. Check each item against a set in O(1).
- **Confusable:** two pointers needs data **sorted by value**. "In the order they tapped in" is time order, not sorted. Sorting first would also lose which repeat came *first*.

> [!question]- Self-check
> A stream of order numbers in arrival order (unsorted). Return the first order number that was submitted twice.
> **Answer:** hash set: seen before.

### Missed: `n ≤ 5 000` → O(n²) is fine
Missed: 2026-12-06 · ✅ 2026-12-07 (1 of 2)

- **Pattern:** read the constraints. At `n ≤ 5 000` a plain double loop (25M steps) is fast enough.
- **Clue you missed:** O(n) / O(n log n) only matters around **10⁵ and up**. Check the table in [[Pattern Codex]].
- **Confusable:** sorting doesn't help with "sum divisible by k". Counting remainders in a hash map does (O(n)).

> [!question]- Self-check
> `n ≤ 500`. What's the time budget?
> **Answer:** O(n³). A triple loop fits.

### Parked

### Cleared
- 2026-12-08 · Stack: give the clue (most recent / nesting)
- 2026-12-08 · Missed: sorted + pairs + O(1) space → two pointers

## Links

- ⬆ [[Scanner]]
- [[Mikoshi/Ripperdoc/Scanner/Quiz|Quiz]] · [[Pattern Codex]]
