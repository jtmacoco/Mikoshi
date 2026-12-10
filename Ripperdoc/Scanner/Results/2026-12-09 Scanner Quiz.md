---
title: 2026-12-09 Scanner Quiz
source: "[[Scanner Results]]"
tags: [ripperdoc, icebreaker, completed]
created: 2026-12-09
level: 1 — Street Kid
score: 8.5 / 9 (94%)
---

# Scanner Quiz — 2026-12-09

## Summary
- Level: 1 — Street Kid
- Score: 8.5 / 9 (94%)
- Streak at level: 2
- Level change: ⬆️ up to 2 — Punk

## Questions
| # | Type | Problem (short) | Answer → Correct | Mark |
|---|---|---|---|---|
| 1 | Name it | Route log reads the same both ways, few variables | two pointers: same forwards/backwards + few variables → two pointers | ✅ |
| 2 | Confusables | Longest back-to-back days with ≤ M minutes, values ≥ 0 | sliding window: longest back-to-back run → sliding window | ✅ |
| 3 | Rewind | [[49. Group Anagrams]] | hash map: rearrangements grouped → hash map (sorted-word key) | ✅ |
| 4 | Name it | First license plate to enter a second time, unsorted | hash map: second time → hash set (map works) | ✅ |
| 5 | Read the constraints | `n ≤ 4 000`, pairs summing to a multiple of 30 | O(n²), double loop → O(n²) fits; hash map of remainders best | ✅ |
| 6 | Name it | Last passing commit, ~30 test runs, `n ≤ 10⁹` | binary search: 30 runs + in order → binary search (pass→fail flips once) | ✅ |
| 7 | Rewind | [[1614. Maximum Nesting Depth of the Parentheses]] | stack: nesting → stack | ✅ |
| 8 | Multiple choice | Keystrokes with `<` as backspace, final text | C) stack: deletes the one before → stack | ✅ |
| 9 | Odd one out | 3 hash problems vs longest substring, no repeats | C, sliding window (no clue) → C, sliding window | 🟡 |
| 10 | ⚡ Preview | Top 20 of 2 × 10⁶ tracks by plays | A) sort → B) min-heap of size 20 | 🟡 (not counted) |

## Missed → Review Queue
- Clue left off: "longest substring" → contiguous → sliding window (odd one out)
- Heap vs sort for top k with k ≪ n: picked sort again (⚡ Preview, Level 2)

## Notes
- Second session ≥ 80% in a row: promoted to Level 2 — Punk.
- Cleared: two pointers vs sliding window, "in order" ≠ sorted, and `n ≤ 5 000` → O(n²).
- Q6: lead with "fails once, then always fails" (it flips once). "In order" alone doesn't justify binary search.
- Q4: a set is enough for "seen before". No counter needed.
- Heap vs sort missed in 3 sessions (2026-12-05, 12-08, 12-09). It's now a main Level 2 pattern, not a preview.
- Rewind tags look fine: 49 `hashtable`, 1614 `stack`.
- ⚡ Preview stays at 2 of 3. The count resets at Level 2.
