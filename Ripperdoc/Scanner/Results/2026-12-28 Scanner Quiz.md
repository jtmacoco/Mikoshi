---
title: 2026-12-28 Scanner Quiz
source: "[[Scanner Results]]"
tags: [ripperdoc, icebreaker, completed]
created: 2026-12-28
level: 3 — Merc
score: 6 / 9 (67%)
---

# Scanner Quiz — 2026-12-28

## Summary
- Level: 3 — Merc
- Score: 6 / 9 (67%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Problem (short) | Answer → Correct | Mark |
|---|---|---|---|---|
| 1 | Name it | Flight vouchers, two-way routes, how many to reach Tokyo? | union-find: both directions → BFS shortest path: fewest equal-cost flights | ❌ |
| 2 | Name it | Mod load order, `x` only works if `y` loaded earlier | topo sort: one comes before the other → topo sort | ✅ |
| 3 | Rewind | [[55. Jump Game]] | greedy: jump the furthest you can → greedy: track the furthest reach | ✅ |
| 4 | Read the constraints | Print every merc crew within budget, `n ≤ 18` | backtracking: every possible crew, no budget → backtracking, O(2ⁿ) | 🟡 |
| 5 | Name it | Storm map, size of the biggest outage | flood fill: dark blocks share sides, find the biggest → grid flood fill | ✅ |
| 6 | Name it | Electric bike on one highway, fewest charging stops | BFS: min number of stops → greedy: ride to the furthest station in range | 🟡 |
| 7 | Confusables | First tunnel joining two rooms already linked: union-find or fast & slow? | union-find: joins two rooms already linked → union-find | ✅ |
| 8 | Rewind | [[973. K Closest Points to Origin]] | greedy and heap: take the k nearest → heap / top K | ✅ |
| 9 | Name it | Keycards open other offices, which can you never enter? | backtracking: try each keycard → graph DFS/BFS: reachable nodes | ❌ |
| 10 | ⚡ Preview | Drone moves right or down, count the routes | C) 2D / grid DP → C) 2D / grid DP | ✅ (not counted) |

## Missed → Review Queue
- "Fewest / first to arrive" → BFS, not DFS: "how many vouchers" called union-find because routes go both ways (Q1)
- Missed: `n ≤ 20` → state the O(2ⁿ) budget. Left it out again (Q4)
- "Minimum" alone isn't a greedy clue → name the safe local choice: "min stops" on a line called BFS (Q6)
- "Every node you can reach" → DFS/BFS, not backtracking: "never get into" called backtracking (Q9)

## Notes
- Q1 and Q6 are a pair: no obviously safe move → BFS. One choice that's always safe → greedy.
- Q1 is the same trap as "how many evenings" on 2026-12-27: "both directions" describes the edges, not the question.
- Q2: right pattern, order flipped. "`x` only works if `y` was loaded earlier" is the edge `y → x`.
- Q3: *track* the furthest reach, don't *jump* the furthest.
- Q8: just say "heap". Sorting everything isn't needed.
- Second ✅ in a row on one-way "needs" → topo sort (Q2). It can clear from 2027-01-04.
- ✅ but too soon to clear: two-way loop → union-find (Q7, from 2026-12-31), connected groups → flood fill (Q5) and every + small n → backtracking (Q4), both from 2027-01-02.
- Rewind tags: 55 `greedy` + `dynamic-programming` and 973 `heap` both fit.
- ⚡ Preview hits: 7 at Level 3.
