---
title: 2026-12-24 Scanner Quiz
source: "[[Scanner Results]]"
tags: [ripperdoc, icebreaker, completed]
created: 2026-12-24
level: 3 — Merc
score: 6.5 / 9 (72%)
---

# Scanner Quiz — 2026-12-24

## Summary
- Level: 3 — Merc
- Score: 6.5 / 9 (72%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Problem (short) | Answer → Correct | Mark |
|---|---|---|---|---|
| 1 | Name it | Museum floor plan, count rooms and find the smallest | flood fill: touching tiles are the same room → flood fill | ✅ |
| 2 | Name it | Dots lost from an IP address, return all valid ones | backtracking: try all valid addresses → backtracking | ✅ |
| 3 | Name it | Two-way power lines added in order, first one that joins every town | union-find: two-way lines → union-find | ✅ |
| 4 | Rewind | [[994. Rotting Oranges]] | BFS: level by level, one per minute → multi-source BFS | ✅ |
| 5 | Read the constraints | Every topping set with no clashing pair, `n ≤ 18` | backtracking: every possible set, no budget → backtracking, O(2ⁿ) | 🟡 |
| 6 | Name it | Spreadsheet cells, "x needs y", can all be calculated? | union-find: "x needs y" → topo sort: one-way dependency | ❌ |
| 7 | Name it | Blankets and dogs, most dogs with one that fits | greedy: smallest dog, smallest blanket that fits (after follow-up) → greedy (sort both) | ✅ |
| 8 | Rewind | [[417. Pacific Atlantic Water Flow]] | flood fill: cells that can reach both oceans → flood fill from the edges | ✅ |
| 9 | Odd one out | Biggest lake / path to exit? / how soon out of a maze / recolor pixels | B, "uses union-find" → C: "how soon" needs BFS, others are flood fill | ❌ |
| 10 | ⚡ Preview | Split items into two equal totals, `n ≤ 200`, value ≤ 100 | A) greedy → C) knapsack / subset sum DP | ❌ (not counted) |

## Missed → Review Queue
- Topo sort vs union-find: "x needs y" called union-find. Back in the queue after clearing 2026-12-21 (Q6)
- "Fewest / first to arrive" → BFS, not DFS: missed "how soon" in the odd one out (Q9)
- Missed: `n ≤ 20` → state the O(2ⁿ) budget. Left it out again (Q5)
- "Equal split" + small values → subset sum DP, not greedy (⚡ Preview, Level 4) (Q10)

## Notes
- Two-way loop → union-find: second ✅ in a row (Q3). It can clear from 2026-12-31.
- First ✅ since the last miss: "connected groups → flood fill" (Q1, Q8) and "every + small n → backtracking" (Q2).
- Q3 ✅ and Q6 ❌ are a pair: two-way link → union-find, one-way "needs" → topo sort.
- Q4 ✅ then Q9 ❌ on the same BFS item. The miss came after the ✅, so it stays at 0 ✅ since.
- Q9: "can you get there?" → flood fill. "How soon?" → BFS.
- Q10: greedy breaks on `3, 3, 2, 2, 2` (7 and 5, but 6 and 6 is possible).
- Rewind tags: 994 and 417 are tagged only `graph`, which fits both.
- ⚡ Preview hits: still 4 at Level 3.
