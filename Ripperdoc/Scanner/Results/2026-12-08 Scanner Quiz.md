---
title: 2026-12-08 Scanner Quiz
source: "[[Scanner Results]]"
tags: [ripperdoc, icebreaker, completed]
created: 2026-12-08
level: 1 — Street Kid
score: 9 / 9 (100%)
---

# Scanner Quiz — 2026-12-08

## Summary
- Level: 1 — Street Kid
- Score: 9 / 9 (100%)
- Streak at level: 1
- Level change: none

## Questions
| # | Type | Problem (short) | Answer → Correct | Mark |
|---|---|---|---|---|
| 1 | Name it | Longest back-to-back hours with ≤ M packages, values ≥ 1 | sliding window: contiguous + at most M (after follow-up) → sliding window | ✅ |
| 2 | Name it | Most-picked username, unsorted | hash map: picked by the most → hash map (frequency) | ✅ |
| 3 | Rewind | [[2958. Length of Longest Subarray With at Most K Frequency]] | sliding window: longest contiguous → sliding window + hash map | ✅ |
| 4 | Name it | Drawing app Undo reverses last action | stack: undo reverses last action → stack (most recent) | ✅ |
| 5 | Multiple choice | Sorted shelf, last ID ≤ x, q queries | C) binary search: sorted + last ≤ x → binary search | ✅ |
| 6 | Confusables | Transactions in time order, any pair sums to T | hash set: not sorted, time order ≠ value order (after follow-up) → hash set | ✅ |
| 7 | Name it | Sorted hold weights, count pairs ≤ L, few variables | two pointers: sorted + pairs → two pointers | ✅ |
| 8 | Read the constraints | `n ≤ 10⁹`, largest r with r² ≤ n | O(log n), binary search over 1..n → O(log n), binary search on the value | ✅ |
| 9 | Rewind | [[3884. First Matching Character From Both Ends]] | two pointers: both ends → two pointers | ✅ |
| 10 | ⚡ Preview | k nearest of 10⁶ drivers, k ≈ 5 | A) sort → B) heap of size k | 🟡 (not counted) |

## Missed → Review Queue
- Heap vs sort for k nearest — picked sort; k ≪ n means a heap of size k (⚡ Preview, Level 2)

## Notes
- First perfect session. Streak at Level 1 is now 1 of 2.
- Cleared: "Stack: give the clue" and "sorted + pairs + O(1) space → two pointers".
- Q1 and Q6 needed a follow-up before the real clue came out. Lead with the deciding clue: "contiguous", "unsorted".
- Q7: also say "few variables → O(1) space". That's what rules out the hash map.
- Q8: lead with `n ≤ 10⁹` → O(n) too slow. The size of `n` is the deciding clue.
- Rewind tags look fine: 2958 `sliding-window` + `hashtable`, 3884 `two-pointer`.
- ⚡ Preview stays at 2 of 3 hits at this level.
