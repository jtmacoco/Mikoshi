---
title: 2026-12-18 Scanner Quiz
source: "[[Scanner Results]]"
tags: [ripperdoc, icebreaker, completed]
created: 2026-12-18
level: 3 — Merc
score: 5.5 / 9 (61%)
---

# Scanner Quiz — 2026-12-18

## Summary
- Level: 3 — Merc
- Score: 5.5 / 9 (61%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Problem (short) | Answer → Correct | Mark |
|---|---|---|---|---|
| 1 | Name it | Largest island in a coastline grid | union-find: touching land cells → flood fill (union-find also valid) | ✅ |
| 2 | Name it | Slot machine `next(x)`, ever repeats?, no room for history | fast & slow: repeats + can't store history → fast & slow (Floyd) | ✅ |
| 3 | Name it | Every 4-card hand from 12 distinct cards | hash set: "distinct" → backtracking (combinations), `n ≤ 12` | ❌ |
| 4 | Rewind | [[994. Rotting Oranges]] | DFS: grid + each minute → multi-source BFS: minimum minutes | 🟡 |
| 5 | Confusables | Two-way cables arriving, count networks after each | union-find: two-way → union-find | ✅ |
| 6 | Name it | Van with station boosts, can it reach the last station? | prefix sum: adding up charge → greedy (farthest reach) | ❌ |
| 7 | Name it | 4-dial lock with jam combos, fewest moves to target | backtracking: "combinations" → BFS shortest path on states | ❌ |
| 8 | Rewind | [[207. Course Schedule]] | DFS: "two-way graph" → topo sort (DFS cycle detection valid) | ✅ |
| 9 | Name it | Read-only forwarding table 1..n, find repeat, O(1) memory | fast & slow: values point to indices + O(1) → fast & slow | ✅ |
| 10 | ⚡ Preview | Ways to climb n stairs, 1 or 2 steps | C) 1D DP → 1D DP | ✅ (not counted) |

## Missed → Review Queue
- Missed: "fewest moves / minutes", equal-cost moves → BFS. Picked DFS (Q4) and backtracking (Q7)
- Missed: "every / all" + small `n` → backtracking. Picked hash set because the cards were "distinct"
- Missed: "can you reach" + a jump range from each spot → greedy. Picked prefix sum ("adding up charge")

## Notes
- First session at Level 3. Union-find and fast & slow are solid. The new search patterns (BFS shortest path, backtracking, greedy) haven't clicked yet.
- Cleared: "fast & slow in disguise: values point to indices" (✅ 2026-12-13 and today).
- First ✅ toward clearing: "gets stuck in a loop → fast & slow" (named right away, no follow-up) and "topo sort vs union-find".
- Q1: union-find is valid. Flood fill is the default on a grid that never changes.
- Q8: DFS was right, but the clue was backwards. Prerequisites are **directed** edges. Two-way edges → union-find (Q5).
- Q7 and Q3: the problem's wording ("combination", "distinct") pulled you away from what was asked. Read the question being asked (fewest / every), not the nouns.
- Q9 follow-up: XOR only works if the duplicate appears exactly twice and nothing is missing.
- Rewind tags: 994 and 207 are tagged only `graph`. `bfs` and `topological-sort` tags would fit too (not edited).
- ⚡ Preview hits: 1 of 3 at Level 3.
