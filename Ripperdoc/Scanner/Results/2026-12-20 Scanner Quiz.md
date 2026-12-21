---
title: 2026-12-20 Scanner Quiz
source: "[[Scanner Results]]"
tags: [ripperdoc, icebreaker, completed]
created: 2026-12-20
level: 3 — Merc
score: 7.5 / 9 (83%)
---

# Scanner Quiz — 2026-12-20

## Summary
- Level: 3 — Merc
- Score: 7.5 / 9 (83%)
- Streak at level: 1
- Level change: none

## Questions
| # | Type | Problem (short) | Answer → Correct | Mark |
|---|---|---|---|---|
| 1 | Name it | Package manager, deps before packages, return an install order or empty | topo sort: installed before + return an order → topo sort | ✅ |
| 2 | Name it | Farm grid of crop codes, count same-crop fields sharing a side | flood fill: number of separate fields → grid flood fill | ✅ |
| 3 | Rewind | [[17. Letter Combinations of a Phone Number]] | backtracking: go through every digit's letters → backtracking | ✅ |
| 4 | Name it | Most whole shows you can watch, one at a time | intervals: overlap, sort by end (after follow-up) → greedy interval scheduling, sort by end | ✅ |
| 5 | Confusables | Warehouse robot, equal-cost moves, min moves to station | BFS: min number of moves → BFS shortest path | ✅ |
| 6 | Name it | Office router tree + one extra two-way cable, return it | fast & slow: there's a loop → union-find | ❌ |
| 7 | Read the constraints | Every split of `n ≤ 15` pieces into equal-weight teams | backtracking: every way, O(2ⁿ) (after follow-up) → backtracking, O(2ⁿ) | ✅ |
| 8 | Rewind | [[134. Gas Station]] | greedy: take max to reach next → greedy (reset start when tank < 0) | ✅ |
| 9 | Odd one out | 3 one-way ordering problems / two-way friend circles | C, "two pointers, loops" → C: union-find (two-way + count groups) | 🟡 |
| 10 | ⚡ Preview | Fewest coins from {1, 3, 4} | C) DP → C) DP (coin change) | ✅ (not counted) |

## Missed → Review Queue
- Loop in a two-way graph → union-find, not fast & slow. Picked fast & slow again for the extra cable (Q6), and "two pointers" for friend circles (Q9)

## Notes
- First session ≥ 80% at Level 3. One more in a row → level up.
- Cleared: "fewest moves → BFS shortest path" (✅ 2026-12-19 and today).
- First ✅ toward clearing: "A needs B → topo sort" (Q1), "connected groups → flood fill" (Q2), and "every + small n → backtracking" (Q7).
- Q4: "sort by end" came after a follow-up. Name it greedy: finishing earliest leaves the most room.
- Q7: the time budget came only after a follow-up. Lead with it: `n ≤ 20` → 2ⁿ.
- Q8: right pattern, but you don't choose how much fuel to take. When the tank goes negative, move the start to `i + 1`.
- Q6 + Q9: "loop" and "circles" keep pulling you toward pointers. Check whether each node has exactly one next. Two-way edges → union-find.
- Rewind tags: 17 `backtracking` and 134 `greedy` both fit.
- ⚡ Preview hits: 3 of 3 at Level 3. May be ready to level up early.
