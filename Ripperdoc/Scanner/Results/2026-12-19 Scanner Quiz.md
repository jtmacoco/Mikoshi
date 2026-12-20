---
title: 2026-12-19 Scanner Quiz
source: "[[Scanner Results]]"
tags: [ripperdoc, icebreaker, completed]
created: 2026-12-19
level: 3 — Merc
score: 4.5 / 9 (50%)
---

# Scanner Quiz — 2026-12-19

## Summary
- Level: 3 — Merc
- Score: 4.5 / 9 (50%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Problem (short) | Answer → Correct | Mark |
|---|---|---|---|---|
| 1 | Name it | Drone on a grid with no-fly blocks, fewest moves to drop point | BFS: "fewest moves" (after follow-up) → BFS shortest path, equal-cost moves | ✅ |
| 2 | Rewind | [[78. Subsets]] | backtracking: "subsets in any order" → backtracking: "every" subset, `n ≤ 10` | ✅ |
| 3 | Name it | Kitchen prep components, "A needs B", return a make order | DFS: go through the graph, then skipped the follow-up → topo sort: directed deps + valid order | ❌ |
| 4 | Name it | Screensaver pixel `step(p)`, revisits?, cycle start, few variables | fast & slow: revisits + few variables → fast & slow (Floyd) | ✅ |
| 5 | Name it | Server tree + one extra two-way cable, return it | fast & slow: "finding the loop" → union-find: two-way edge joining an existing group | ❌ |
| 6 | Rewind | [[130. Surrounded Regions]] | skip → grid flood fill from the border `O`s | ❌ |
| 7 | Name it | Frog on lily pads, jump 1..power[i], reach the last pad? | greedy: reach the last pad → greedy (farthest reach) | ✅ |
| 8 | Name it | Every valid order of 8 talks with forbidden back-to-back pairs | skip → backtracking (permutations + pruning) | ❌ |
| 9 | Odd one out | Knight moves / multi-source fire / word ladder / count oil fields | D, "doesn't use BFS" → D: counts groups (flood fill), others are fewest steps | 🟡 |
| 10 | ⚡ Preview | No two adjacent houses, max cash | C) 1D DP → 1D DP | ✅ (not counted) |

## Missed → Review Queue
- Missed: "A needs B" + return an order → topo sort. Said DFS with no clue, then skipped
- Loop in a two-way graph → union-find, not fast & slow. Fast & slow needs exactly one "next" per node
- Missed: "connected groups" on a grid → flood fill. Skipped Q6. Q9 picked the right one but said "doesn't use BFS" (flood fill can be BFS)
- Missed again: "every / all" + small `n` → backtracking. Skipped Q8 (talk orders, `n = 8`)

## Notes
- Score is exactly 50%, so it doesn't count toward the < 50% streak. Staying at Level 3.
- Cleared: "gets stuck in a loop" + O(1) → fast & slow (✅ 2026-12-18 and today).
- First ✅ toward clearing: "fewest moves → BFS" (Q1) and "can you reach → greedy" (Q7).
- Q5: "loop" pulled you to fast & slow. That only works when each node has one next (`f(x)`, a linked list). Two-way cables → union-find.
- Q2 ✅ and Q8 ❌ on the same idea: "every" + small `n`. You got it when the problem said "subsets". When it said "orders", you didn't.
- Q7: the greedy tracks the farthest reach. It doesn't pick a step.
- Four skips (Q3 follow-up, Q6, Q8). The new Level 3 patterns are what's dragging the score: topo sort, flood fill, backtracking. Reread the Level 3 section of the Codex.
- Rewind tags: 78 `backtracking` and 130 `graph` both fit.
- ⚡ Preview hits: 2 of 3 at Level 3.
