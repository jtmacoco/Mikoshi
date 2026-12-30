---
title: 2026-12-30 Scanner Quiz
source: "[[Scanner Results]]"
tags: [ripperdoc, icebreaker, completed]
created: 2026-12-30
level: 3 — Merc
score: 4 / 9 (44%)
---

# Scanner Quiz — 2026-12-30

## Summary
- Level: 3 — Merc
- Score: 4 / 9 (44%)
- Streak at level: 0 (first session under 50%)
- Level change: none

## Questions
| # | Type | Problem (short) | Answer → Correct | Mark |
|---|---|---|---|---|
| 1 | Name it | One-way item swaps, smallest number of trades from knife to cyberdeck | topo sort: never does the reverse → BFS shortest path: equal-cost trades | ❌ |
| 2 | Read the constraints | Print every equal split of loot, `n ≤ 18` | backtracking: print every split, 2^18 → backtracking, O(2ⁿ) | ✅ |
| 3 | Rewind | [[134. Gas Station]] | union-find: it's a loop → greedy: one pass, restart when the tank goes negative | ❌ |
| 4 | Name it | Detective interviews everyone named, return all who get interviewed | union-find: return everyone, large n → graph DFS/BFS: reachable nodes, one-way links | ❌ |
| 5 | Confusables | Implants with "has to be in before" rules, can all be installed? | topo sort: one has to be in before the other → topo sort | ✅ |
| 6 | Name it | Power lines added one at a time, when is it all one network? | union-find: lines given in install order (after follow-up) → union-find | ✅ |
| 7 | Rewind | [[130. Surrounded Regions]] | flood fill: group of side-by-side `O`s → flood fill from the edges | ✅ |
| 8 | Name it | Cameras covering `L` meters each, fewest to cover every door | BFS: fewest cameras → greedy: sort, start at the first uncovered door | ❌ |
| 9 | Odd one out | Trucks / festival shows / knight moves / ladder rungs | B, "returning the most" → C: BFS shortest path, others are greedy | ❌ |
| 10 | ⚡ Preview | Tokens worth 1, 7 and 10, fewest that pay exactly `T` | C) knapsack DP → C) knapsack DP | ✅ (not counted) |

## Missed → Review Queue
- "Fewest / first to arrive" → BFS, not DFS: smallest number of trades called topo sort (Q1), knight moves not spotted as BFS (Q9)
- "Every node you can reach" → DFS/BFS, not backtracking: "everyone interviewed" called union-find on one-way links (Q4)
- "Minimum" alone isn't a greedy clue → name the safe local choice: "fewest cameras" called BFS (Q8)
- "Loop" in the story isn't a union-find clue → look at the question: new item (Q3)

## Notes
- Q1 and Q8 are a pair: fewest *moves from here to there* → BFS. Fewest *things to cover or group*, with a safe pick → greedy.
- Q1, Q3 and Q4 are the same slip: the clue came from the shape of the links (one-way, loop), not from what's asked.
- Q2: first ✅ on the budget since 2026-12-26.
- Q6: "both ways" only *allows* union-find. Edges arriving one by one is the real clue.
- Q9: most vs fewest is only wording. Ask whether there's a safe pick.
- ✅ but too soon to clear: one-way "needs" → topo sort (Q5, from 2027-01-04), connected groups → flood fill (Q7) and every + small n → backtracking (Q2), both from 2027-01-02.
- Q10 counts as the second ✅ on subset sum DP, not greedy. It can clear from 2027-01-06.
- Rewind tags: 134 `greedy` and 130 `graph` both fit.
- ⚡ Preview hits: 9 at Level 3.
