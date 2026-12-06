---
title: 2026-12-05 Scanner Quiz
source: "[[Scanner Results]]"
tags: [ripperdoc, icebreaker, completed]
created: 2026-12-05
level: 1 — Street Kid
score: 6.5 / 9 (72%)
---

# Scanner Quiz — 2026-12-05

## Summary
- Level: 1 — Street Kid
- Score: 6.5 / 9 (72%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Problem (short) | Answer → Correct | Mark |
|---|---|---|---|---|
| 1 | Name it | Longest run of error log with ≤ 2 distinct codes | two pointers → sliding window | ❌ |
| 2 | Multiple choice | Sorted weights, count pairs < L, O(1) space | stack → two pointers | ❌ |
| 3 | Name it | Markup tags close the most recently opened tag | stack (no clue) → stack | 🟡 |
| 4 | Rewind | [[121. Best Time to Buy and Sell Stock]] | two pointers → sliding window (two pointers valid) | ✅ |
| 5 | Read the constraints | `n ≤ 10⁵` → budget + patterns | O(n log n); BS, hash map, two pointers → O(n log n)/O(n), all L1 | ✅ |
| 6 | Name it | Unsorted expenses, two days sum to T | hash map: unsorted + pair sum → hash map | ✅ |
| 7 | Multiple choice | Sorted timestamps, first event ≥ t, q queries | binary search → binary search | ✅ |
| 8 | Confusables | Longest substring with no repeated char | sliding window: substring → sliding window | ✅ |
| 9 | Rewind | [[888. Fair Candy Swap]] | binary search → binary search (hash set also valid) | ✅ |
| 10 | ⚡ Preview | k closest drivers to origin | stack → heap | ❌ (not counted) |

## Missed → Review Queue
- Two pointers vs sliding window: called a contiguous "at most k" run two pointers
- Missed: sorted + pairs + O(1) space → two pointers
- Stack: named it without the clue (most recent / nesting)
- Missed: k closest → heap (⚡ Preview, Level 2)

## Notes
- Strongest: hash map and binary search (both clean, with clues).
- Weakest: two pointers vs sliding window. Missed in Q1, then got it right in Q8 after seeing "substring".
- "Stack" was the fallback guess twice (Q2, Q10). If no clue points to nesting or most recent, it's not a stack.
- Rewind tags look fine. 888 is tagged binary-search, and a hash set also works.
