---
title: 2026-12-26 Scanner Quiz
source: "[[Scanner Results]]"
tags: [ripperdoc, icebreaker, completed]
created: 2026-12-26
level: 3 — Merc
score: 6.5 / 9 (72%)
---

# Scanner Quiz — 2026-12-26

## Summary
- Level: 3 — Merc
- Score: 6.5 / 9 (72%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Problem (short) | Answer → Correct | Mark |
|---|---|---|---|---|
| 1 | Name it | Safe with 4 wheels and alarm codes, how quickly to the target? | greedy: "go as quick as you can" → BFS shortest path: fewest equal-cost turns | ❌ |
| 2 | Name it | Skill `b` locked until `a`, can every skill be unlocked? | union-find: "b needs a" → topo sort: one-way dependency | ❌ |
| 3 | Rewind | [[22. Generate Parentheses]] | backtracking: build every well-formed string → backtracking | ✅ |
| 4 | Name it | Noodle stand, exact change for $5 / $10 / $20 | greedy: give the $10 first, $5s are more flexible (after follow-up) → greedy | ✅ |
| 5 | Read the constraints | List every gadget combination that fits, `n ≤ 20` | backtracking, O(2ⁿ · n), about 1 million subsets → same | ✅ |
| 6 | Name it | Heat photo of a forest, one crew per fire | flood fill: burning cells share a side → grid flood fill | ✅ |
| 7 | Rewind | [[253 Meeting Rooms II]] | greedy: sort by start, reuse the earliest-ending room (after follow-up) → intervals: sort by start + min-heap | ✅ |
| 8 | Name it | Live log of two-way `link x y` and `ask x y` | union-find: two-way → union-find | ✅ |
| 9 | Odd one out | Knight jumps / every reachable station / rumor days / word chain | B, "backtracking: list every station" → B: graph DFS/BFS, others are BFS shortest path | 🟡 |
| 10 | ⚡ Preview | Spend a gift card exactly, `n ≤ 200`, `C ≤ 10⁴` | B) subset sum DP → B) subset sum DP | ✅ (not counted) |

## Missed → Review Queue
- "Fewest / first to arrive" → BFS, not DFS: "how quickly, counted in turns" called greedy (Q1)
- Topo sort vs union-find: "locked until" called union-find again (Q2)
- "Every node you can reach" → DFS/BFS, not backtracking: new item (Q9)

## Notes
- Q2 ❌ and Q8 ✅ are a pair again: one-way "needs" → topo sort, two-way link → union-find.
- Q5: first ✅ on stating the budget, with the formula and the actual number.
- Two-way loop → union-find: ✅ again (Q8), but only 2 days after the second ✅. It can still clear from 2026-12-31.
- Second ✅ on "connected groups → flood fill" (Q6) and "every + small n → backtracking" (Q3, Q5). Both can clear from 2027-01-02.
- Q7: start/end times → say "intervals: sort by start + heap", not just greedy.
- Q9: every *combination or path* → backtracking. Every *node you can reach* → DFS/BFS. The shared BFS pattern wasn't named.
- Rewind tags: 22 `backtracking` and 253 `intervals` both fit.
- ⚡ Preview hits: 5 at Level 3. First ✅ on subset sum over greedy.
