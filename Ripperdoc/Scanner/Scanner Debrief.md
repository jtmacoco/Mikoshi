---
title: Scanner Debrief
source: "[[Scanner]]"
tags: [ripperdoc, icebreaker, jacked-in]
created: 2026-12-05
status: active
---

## Description

Review this before each scan. It's built from the [[Mikoshi/Ripperdoc/Scanner/Quiz#Review Queue|Review Queue]], most-missed first. Each entry has the pattern, the clue you missed, and a short self-check problem.

Built from: [[2026-12-05 Scanner Quiz]]

## Notes

### Two pointers vs sliding window
Missed: 2026-12-05

- **Pattern:** sliding window
- **Clue you missed:** a **contiguous** run plus a limit ("at most 2 different codes"). Longest/shortest + contiguous means window.
- **Confusable:** two pointers is for **sorted** data or comparing from both ends. A window's two indices move the same direction to hold a contiguous range.

> [!question]- Self-check
> Shortest stretch of a sensor's readings (all positive) whose sum is at least `S`. `n ≤ 10⁵`, unsorted.
> **Answer:** sliding window: contiguous + positive values, so growing only adds.

### Missed: sorted + pairs + O(1) space → two pointers
Missed: 2026-12-05

- **Pattern:** two pointers
- **Clue you missed:** **sorted** input, **pairs**, O(1) extra space. Start at both ends and move inward.
- **Confusable:** a hash set also finds pairs, but it ignores the sorting and uses O(n) space. A stack has nothing to do with pairs.

> [!question]- Self-check
> Sorted list of scores: does any pair sum to exactly `T`? No extra memory allowed.
> **Answer:** two pointers: sorted + pair + O(1) space.

### Stack: give the clue (most recent / nesting)
Missed: 2026-12-05

- **Pattern:** stack. You named it but gave no clue.
- **Clue to say:** "matches the **most recently** opened" or **nesting**. That last-in-first-out shape is the whole signal.
- **Confusable:** counting with a hash map loses order, so it can't tell `<b><i></b></i>` is invalid.
- **Watch out:** you guessed stack twice when nothing nested (Q2, Q10). No nesting or "most recent" means it isn't a stack.

> [!question]- Self-check
> A text editor gets keystrokes, where `#` means backspace. Return the final text.
> **Answer:** stack: each `#` undoes the **most recent** character.

### Missed: k closest → heap (⚡ Preview)
Missed: 2026-12-05 · Level 2

- **Pattern:** heap / top K
- **Clue you missed:** "the **k** closest/largest" with k much smaller than n. Keep a heap of size k.
- **Confusable:** sorting works but costs O(n log n) to keep only k items. Heap is O(n log k).

> [!question]- Self-check
> Stream of game scores: always be able to report the 3rd highest so far.
> **Answer:** heap: kth largest + stream, so a min-heap of size k.

### Parked

### Cleared

## Links

- ⬆ [[Scanner]]
- [[Mikoshi/Ripperdoc/Scanner/Quiz|Quiz]] · [[Pattern Codex]]
