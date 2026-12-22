---
title: 2026-12-21 Scanner Quiz
source: "[[Scanner Results]]"
tags: [ripperdoc, icebreaker, completed]
created: 2026-12-21
level: 3 — Merc
score: 5.5 / 9 (61%)
---

# Scanner Quiz — 2026-12-21

## Summary
- Level: 3 — Merc
- Score: 5.5 / 9 (61%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Problem (short) | Answer → Correct | Mark |
|---|---|---|---|---|
| 1 | Name it | Theme park two-way walkways, was each new one wasted? | greedy: "can reach each other" → union-find: two-way + already connected | ❌ |
| 2 | Name it | Grid, many charging pads, minutes until the first scout reaches each cell | DFS (after follow-up): can reach an end state → multi-source BFS: "first" to arrive, equal-cost moves | ❌ |
| 3 | Rewind | [[261. Graph Valid Tree]] | union-find: undirected, no cycle + one component → union-find | ✅ |
| 4 | Name it | Hiker refills `water[i]`, can they reach the last waypoint? | greedy: take max refill → greedy (farthest reach) | ✅ |
| 5 | Confusables | Module imports, can every module compile? | topo sort: b before a, directed → topo sort | ✅ |
| 6 | Name it | Every dictionary word on a 4 × 4 board, no cell reused | graph DFS / flood fill: neighboring cells → backtracking (DFS + unmark) | 🟡 |
| 7 | Rewind | [[45. Jump Game II]] | greedy: min jumps → greedy (level-by-level reach) | ✅ |
| 8 | Name it | Biggest forest on a 1000 × 1000 photo | DFS: "check every possible path" → flood fill: connected groups | 🟡 |
| 9 | Read the constraints | Every lineup of `n ≤ 16` players summing to T | backtracking: every way, no budget → backtracking, O(2ⁿ) | 🟡 |
| 10 | ⚡ Preview | Count right/down paths on a grid | C) 2D DP → 2D DP | ✅ (not counted) |

## Missed → Review Queue
- Loop in a two-way graph → union-find: "can reach each other" read as greedy reach (Q1)
- "Fewest / first to arrive" → BFS, not DFS: back in the queue after clearing 2026-12-20 (Q2)
- "Every / all" + small n → backtracking: board words called flood fill. A path has to unmark its cells (Q6)
- "Connected groups" on a grid → flood fill: right engine, but the clue was "every path" (Q8)
- Missed: `n ≤ 20` → state the O(2ⁿ) budget. Left it out of a constraints question (Q9)

## Notes
- Cleared: "A needs B → topo sort", "can you reach → greedy" and "topo sort vs union-find" (✅ 2026-12-20 and today).
- Q1 ❌ then Q3 ✅ on the same union-find item. The ✅ came after the miss, so it counts as 1 ✅ since.
- Q2: "can reach" → DFS/flood fill, "how soon / first" → BFS. The question is asking about time.
- Q6 and Q8 are opposites: a path that can't reuse cells → backtracking (unmark). Groups → flood fill (mark for good).
- The ≥ 80% streak resets. Not < 50%, so staying at Level 3.
- Rewind tags: 261 is tagged only `graph` (`union-find` fits). 45 `greedy` + `dynamic-programming` both fit.
- ⚡ Preview hits: 4 at Level 3.
