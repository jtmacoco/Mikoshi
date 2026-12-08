---
title: Scanner Debrief
source: "[[Scanner]]"
tags: [ripperdoc, icebreaker, jacked-in]
created: 2026-12-05
status: active
---

## Description

Review this before each scan. It's built from the [[Mikoshi/Ripperdoc/Scanner/Quiz#Review Queue|Review Queue]], most-missed first. Each entry has the pattern, the clue you missed, and a short self-check problem.

Built from: [[2026-12-07 Scanner Quiz]] · [[2026-12-06 Scanner Quiz]] · [[2026-12-05 Scanner Quiz]]

## Notes

### Two pointers vs sliding window
Missed: 2026-12-05 · ✅ 2026-12-06 · 2026-12-07 (count reset to 0 of 2)

- **Pattern:** sliding window
- **Clue you missed:** a **contiguous** run plus a limit ("at most 2 different codes") or a target ("fewest consecutive stops with sum ≥ D"). Longest/shortest + contiguous means window.
- **Confusable:** two pointers is for **sorted** data or comparing from both ends. A window's two indices move the same direction to hold a contiguous range.
- **Watch out:** on 2026-12-07 you gave the window's reasoning ("consecutive", "add up as we go") and then said two pointers. If you said "consecutive", say *sliding window*.

> [!question]- Self-check
> Shortest stretch of a sensor's readings (all positive) whose sum is at least `S`. `n ≤ 10⁵`, unsorted.
> **Answer:** sliding window: contiguous + positive values, so growing only adds.

### Stack: give the clue (most recent / nesting)
Missed: 2026-12-05 · 2026-12-06 · ✅ 2026-12-07 (1 of 2)

- **Pattern:** stack. Twice now you named it without a clue (markup tags, then the browser Back button).
- **Clue to say:** "matches the **most recently** opened", "goes back to the **one just before**", or **nesting**. That last-in-first-out shape is the whole signal.
- **Confusable:** counting with a hash map loses order, so it can't tell `<b><i></b></i>` is invalid.
- **Watch out:** last session you guessed stack twice when nothing nested. No nesting or "most recent" means it isn't a stack.

> [!question]- Self-check
> A text editor gets keystrokes, where `#` means backspace. Return the final text.
> **Answer:** stack: each `#` undoes the **most recent** character.

### Missed: sorted + pairs + O(1) space → two pointers
Missed: 2026-12-05 · 2026-12-06 (right pattern, no clue) · ✅ 2026-12-07 (1 of 2)

- **Pattern:** two pointers
- **Clue you missed:** **sorted** input, **pairs**, O(1) extra space. Start at both ends and move inward. Say all three.
- **Confusable:** a hash set also finds pairs, but it ignores the sorting and uses O(n) space. A stack has nothing to do with pairs.

> [!question]- Self-check
> Sorted list of scores: does any pair sum to exactly `T`? No extra memory allowed.
> **Answer:** two pointers: sorted + pair + O(1) space.

### Hash set vs two pointers: "in order" ≠ sorted
Missed: 2026-12-07

- **Pattern:** hash set
- **Clue you missed:** "shows up a **second time**" = seen before. Check each item against a set in O(1).
- **Confusable:** two pointers needs data **sorted by value**. "In the order they tapped in" is time order, not sorted. Sorting first would also lose which repeat came *first*.

> [!question]- Self-check
> A stream of order numbers in arrival order (unsorted). Return the first order number that was submitted twice.
> **Answer:** hash set: seen before.

### Missed: k closest → heap (⚡ Preview)
Missed: 2026-12-05 · ✅ 2026-12-06 (1 of 2) · Level 2

- **Pattern:** heap / top K
- **Clue you missed:** "the **k** closest/largest" with k much smaller than n. Keep a heap of size k.
- **Confusable:** sorting works but costs O(n log n) to keep only k items. Heap is O(n log k).

> [!question]- Self-check
> Stream of game scores: always be able to report the 3rd highest so far.
> **Answer:** heap: kth largest + stream, so a min-heap of size k.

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

## Links

- ⬆ [[Scanner]]
- [[Mikoshi/Ripperdoc/Scanner/Quiz|Quiz]] · [[Pattern Codex]]
