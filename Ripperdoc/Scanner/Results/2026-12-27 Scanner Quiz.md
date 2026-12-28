---
title: 2026-12-27 Scanner Quiz
source: "[[Scanner Results]]"
tags: [ripperdoc, icebreaker, completed]
created: 2026-12-27
level: 3 — Merc
score: 6 / 9 (67%)
---

# Scanner Quiz — 2026-12-27

## Summary
- Level: 3 — Merc
- Score: 6 / 9 (67%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Problem (short) | Answer → Correct | Mark |
|---|---|---|---|---|
| 1 | Name it | Film scenes, `a` shot before `b`, return a schedule | topo sort: a comes before b → topo sort | ✅ |
| 2 | Name it | Malware spreads over two-way cables, list every infected server | union-find: two-way → graph DFS/BFS (union-find is a valid alternative) | ✅ |
| 3 | Rewind | [[435. Non-overlapping Intervals]] | sort by start, remove the one that ends later (after follow-up) → intervals: sort + greedy | ✅ |
| 4 | Name it | Elevator with up `u` / down `d` buttons, minimum presses | greedy: min number of presses → BFS shortest path: equal-cost moves | ❌ |
| 5 | Read the constraints | Print every running order, no two metal bands in a row, `n ≤ 9` | backtracking: every order, no budget → backtracking, O(n!) | 🟡 |
| 6 | Confusables | Burst pipe on a grid, does the water ever reach the drain? | flood fill: "can it reach" → flood fill | ✅ |
| 7 | Name it | Rafts for at most two people and `L` kilos, fewest rafts | greedy: "min number", then "already sorted, at most 2" → greedy: sort, pair heaviest with lightest | 🟡 |
| 8 | Rewind | [[133. Clone Graph]] | DFS: each node has neighbors → graph DFS/BFS + hash map | ✅ |
| 9 | Name it | Introductions through friends, how many evenings to meet the fixer? | union-find: goes both ways → BFS shortest path: "how many evenings until" | ❌ |
| 10 | ⚡ Preview | Vending machines in a row, no two neighbors, most cash | C) 1D DP → C) 1D DP | ✅ (not counted) |

## Missed → Review Queue
- "Fewest / first to arrive" → BFS, not DFS: "min presses" called greedy (Q4), "how many evenings" called union-find (Q9)
- Missed: `n ≤ 20` → state the O(2ⁿ) budget. Left the budget out again, O(n!) this time (Q5)
- "Minimum" alone isn't a greedy clue → name the safe local choice: new item (Q7)

## Notes
- First ✅ since the last miss on one-way "needs" → topo sort (Q1) and "every node you can reach" → DFS/BFS (Q8).
- Q2: valid with union-find, but DFS/BFS wasn't named, so it doesn't count toward that queue item. Q8 does.
- Q2 and Q9 are a pair: "goes both ways" describes the edges, not the question. *Which ones* can be reached → DFS/BFS. *How many steps* → BFS.
- Q4 and Q7 are a pair: minimum *moves between states* → BFS. Minimum *groups* with a safe pick each time → greedy.
- Q5: "every + small n → backtracking" was right again, but too soon after the second ✅. It can clear from 2027-01-02.
- Q7: the list was "in no particular order". Sorting is a step to do, not a given.
- Rewind tags: 435 `intervals` and 133 `graph` both fit.
- ⚡ Preview hits: 6 at Level 3.
