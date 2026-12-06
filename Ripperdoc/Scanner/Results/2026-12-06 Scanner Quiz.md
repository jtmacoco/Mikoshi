---
title: 2026-12-06 Scanner Quiz
source: "[[Scanner Results]]"
tags: [ripperdoc, icebreaker, completed]
created: 2026-12-06
level: 1 — Street Kid
score: 7 / 9 (78%)
---

# Scanner Quiz — 2026-12-06

## Summary
- Level: 1 — Street Kid
- Score: 7 / 9 (78%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Problem (short) | Answer → Correct | Mark |
|---|---|---|---|---|
| 1 | Name it | Longest run of hours with ≤ 3 zero-drop hours | sliding window: contiguous + at most 3 (after follow-up) → sliding window | ✅ |
| 2 | Name it | Browser Back button returns to previous page | stack (no clue) → stack | 🟡 |
| 3 | Rewind | [[283. Move Zeroes]] | two pointers: in place → two pointers | ✅ |
| 4 | Odd one out | 3 contiguous-range problems vs sorted pair sum, no extra memory | D, two pointers (no clue) → D, two pointers | 🟡 |
| 5 | Multiple choice | First broken build, sorted, `n ≤ 10⁹` | binary search: sorted + flips once + first → binary search | ✅ |
| 6 | Rewind | [[349. Intersection of Two Arrays]] | hash set → hash set | ✅ |
| 7 | Confusables | Sorted squares with negatives: two pointers or binary search? | two pointers: not searching for one item → two pointers (both ends) | ✅ |
| 8 | Read the constraints | `n ≤ 5 000`, count pairs with sum divisible by 7 | O(n), sort → O(n²) fine; hash map of remainders best | ❌ |
| 9 | Name it | Spell a message from magazine letters | hash map: each letter once → hash map (counting) | ✅ |
| 10 | ⚡ Preview | 10 slowest requests in a stream | heap (min-heap): 10 slowest so far → heap | ✅ (not counted) |

## Missed → Review Queue
- Stack: named it again with no clue (most recent)
- Sorted + pairs + O(1) space: right pattern, no clue
- Missed: `n ≤ 5 000` → O(n²) is fine; said O(n) and reached for sorting

## Notes
- Strongest: binary search and hash map. Clean, with real clues.
- Weakest: leaving the clue off (Q2, Q4) and reading `n` (Q8).
- Q1 got a follow-up before the no-clue rule was restated mid-session. Later no-clue answers were graded 🟡.
- Sorting doesn't help with divisibility or modulo pairs. Counting remainders does.
- Rewind tags look fine: 283 `two-pointer`, 349 `hash-table`.
- ⚡ Preview hit 1 of 3 at this level.
