---
title: 2026-12-10 Scanner Quiz
source: "[[Scanner Results]]"
tags: [ripperdoc, icebreaker, completed]
created: 2026-12-10
level: 2 — Punk
score: 6.5 / 9 (72%)
---

# Scanner Quiz — 2026-12-10

## Summary
- Level: 2 — Punk
- Score: 6.5 / 9 (72%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Problem (short) | Answer → Correct | Mark |
|---|---|---|---|---|
| 1 | Name it | Min exam rooms for unsorted appointments | intervals: overlapping times → intervals (sort by start + min-heap of ends) | ✅ |
| 2 | Name it | Elevation changes, many day i..j total queries | prefix sum: total change, negatives (after follow-up) → prefix sum: many range queries | 🟡 |
| 3 | Rewind | [[1046. Last Stone Weight]] | heap: take the two heaviest → max-heap | ✅ |
| 4 | Confusables | Top 10 of 5 × 10⁶ songs by plays | heap: no order, n log n slow (after follow-up) → min-heap of size k, k ≪ n | 🟡 |
| 5 | Name it | Digit-square sequence: reaches 1 or loops, O(1) space | skip → fast & slow pointers | ❌ |
| 6 | Name it | Longest stretch with ≤ 2 distinct characters | sliding window: longest stretch → sliding window + hash map | ✅ |
| 7 | Confusables | Rightmost person in each org-chart layer | DFS: goes down one side → BFS: per layer (right-first DFS also works) | 🟡 |
| 8 | Rewind | [[252. Meeting Rooms]] | intervals: checking overlap → intervals (sort by start) | ✅ |
| 9 | Name it | Count runs of P/L days summing to exactly T, negatives | prefix sum: back-to-back runs to T → prefix sum + hash map | ✅ |
| 10 | ⚡ Preview | Fewest steps through a warehouse grid | B) BFS: shortest path → BFS | ✅ (not counted) |

## Missed → Review Queue
- Missed: many range queries → prefix sum. Gave "negatives" as the reason
- Heap vs sort: the pattern was right, but "k ≪ n" didn't come out again
- Missed: "gets stuck in a loop" + O(1) space → fast & slow pointers (not just for linked lists)
- Tree DFS vs BFS: "per layer" → BFS. Described BFS as layer by layer, then picked DFS

## Notes
- First session at Level 2. Intervals are solid (Q1, Q8), including when the heap is needed and when it isn't.
- Negatives rule out a sliding window (Q9). They don't point to prefix sum on their own (Q2).
- Q9: say "+ hash map" with prefix sum when the question is "sum equals k".
- Q6 counts as the first ✅ toward clearing "longest substring → window".
- Heap vs sort has been missed in 4 sessions. The Codex Level 2 Confusables row already covers it. Lead with "k ≪ n".
- Rewind tags look fine: 1046 `heap`, 252 `intervals`.
- ⚡ Preview hits: 1 of 3 at Level 2.
