---
title: 2026-12-29 Scanner Quiz
source: "[[Scanner Results]]"
tags: [ripperdoc, icebreaker, completed]
created: 2026-12-29
level: 3 — Merc
score: 4.5 / 9 (50%)
---

# Scanner Quiz — 2026-12-29

## Summary
- Level: 3 — Merc
- Score: 4.5 / 9 (50%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Problem (short) | Answer → Correct | Mark |
|---|---|---|---|---|
| 1 | Name it | Power cells and drones, most drones in the air | greedy: neediest drone gets the closest cell (after follow-up) → greedy: sort both, closest fit | ✅ |
| 2 | Name it | Terminal with "double" and "minus 3" buttons, presses to show `y` | topo sort: "is it impossible" → BFS shortest path: equal-cost presses | ❌ |
| 3 | Rewind | [[1971. Find if Path Exists in Graph]] | union-find: two-way corridors → union-find (or DFS/BFS) | ✅ |
| 4 | Read the constraints | Print every plus/minus setting that hits `T`, `n ≤ 20` | backtracking: print every setting, no budget → backtracking, O(2ⁿ) | 🟡 |
| 5 | Name it | Files import files, which are never loaded from `main`? | topo sort: files import each other → graph DFS/BFS: reachable nodes | ❌ |
| 6 | Confusables | Metro, two-way tracks, smallest number of tokens: union-find or BFS? | union-find: bi-directional → BFS shortest path | ❌ |
| 7 | Rewind | [[207. Course Schedule]] | topo sort: some courses require another first → topo sort | ✅ |
| 8 | Name it | Contact cards sharing a phone number, how many people? | union-find: shared number, same person → union-find | ✅ |
| 9 | Odd one out | Sliding tiles / balloon shots / ladders and chutes / 3-letter code | D, "backtracking" → B: greedy on intervals, others are BFS shortest path | ❌ |
| 10 | ⚡ Preview | Longest sequence of characters shared by two logs | C) string DP → C) string DP | ✅ (not counted) |

## Missed → Review Queue
- "Fewest / first to arrive" → BFS, not DFS: button presses called topo sort (Q2), tokens called union-find (Q6), code moves called backtracking (Q9)
- Missed: `n ≤ 20` → state the O(2ⁿ) budget. Left it out again (Q4)
- "Every node you can reach" → DFS/BFS, not backtracking: "never loaded from `main`" called topo sort (Q5)

## Notes
- Q3 and Q6 are a pair: same two-way graph. *Can* you get there → union-find or DFS/BFS. *How few* steps → BFS only.
- Q5 and Q7 are a pair: both have one-way links. Which ones can I *reach* → DFS/BFS. Can it all be done, in what *order* → topo sort.
- Third session in a row where "two-way" pulled a fewest-steps question to union-find.
- Q9: "fewest" with a start, a target and equal-cost moves → BFS. "Fewest" to cover or group things with a safe pick → greedy.
- Q1: first ✅ on naming the safe choice, but only when asked. "Most" isn't the clue.
- Q4: options per item, to the power of the number of items: 2²⁰ ≈ 1 million.
- ✅ but too soon to clear: one-way "needs" → topo sort (Q7, from 2027-01-04) and every + small n → backtracking (Q4, from 2027-01-02).
- Rewind tags: 1971 `union-find` and 207 `graph` both fit.
- ⚡ Preview hits: 8 at Level 3. First ✅ on string DP.
