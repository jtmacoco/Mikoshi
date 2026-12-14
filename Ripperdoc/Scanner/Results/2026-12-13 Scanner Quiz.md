---
title: 2026-12-13 Scanner Quiz
source: "[[Scanner Results]]"
tags: [ripperdoc, icebreaker, completed]
created: 2026-12-13
level: 2 — Punk
score: 8.5 / 9 (94%)
---

# Scanner Quiz — 2026-12-13

## Summary
- Level: 2 — Punk
- Score: 8.5 / 9 (94%)
- Streak at level: 2
- Level change: ⬆️ up to 3 — Merc

## Questions
| # | Type | Problem (short) | Answer → Correct | Mark |
|---|---|---|---|---|
| 1 | Name it | Read-only jump table, n + 1 slots, values 1..n, find the repeat, O(1) memory | fast & slow: duplicate + O(1), no hash set → fast & slow (values point to indices) | ✅ |
| 2 | Confusables | Top 50 of 10⁷ streamed readings, tight memory | heap: min-heap of size 50, O(n log k) (after follow-up) → min-heap of size k | ✅ |
| 3 | Name it | Elevation changes, 10⁵ "day i..j total" queries | prefix sum: total between i and j → prefix sum: many range queries | ✅ |
| 4 | Rewind | [[435. Non-overlapping Intervals]] | intervals: non-overlap → intervals (sort by end, greedy) | ✅ |
| 5 | Confusables | Highest salary at each org-chart tier | BFS: tiers = layers → BFS | ✅ |
| 6 | Name it | Count runs of P/L days summing to exactly T, negatives | prefix sum: back-to-back days = T → prefix sum + hash map | ✅ |
| 7 | Rewind | [[141. Linked List Cycle]] | fast & slow: checks if it loops → fast & slow | ✅ |
| 8 | Name it | Insert a booking into sorted, non-overlapping bookings | intervals: overlaps → intervals (insert + merge, O(n)) | ✅ |
| 9 | Name it | `x → (a·x + c) mod m`: does it repeat, loop length, O(1) memory | two pointers, then fast & slow after a follow-up → fast & slow (Floyd) | 🟡 |
| 10 | ⚡ Preview | Two-way cables added one at a time, count networks after each | C) topo sort → B) union-find | ❌ (not counted) |

## Missed → Review Queue
- Missed: "gets stuck in a loop" + O(1) → fast & slow. Said "two pointers" and named fast & slow only after a follow-up
- Topo sort vs union-find: undirected edges + connected components → union-find (⚡ Preview, Level 3)

## Notes
- Second session ≥ 80% in a row: promoted to Level 3 — Merc.
- Cleared: heap vs sort (k ≪ n), many range queries → prefix sum, and tree BFS for "per layer".
- First ✅ toward clearing "fast & slow in disguise" (Q1, values point to indices).
- Q2: "k ≪ n" came out only after a follow-up again. Lead with it.
- Q6: "+ hash map" left off with prefix sum for "sum equals k" (second time). Not marked down. Say it.
- Q9: the clue was right. "Two pointers" is a Level 1 pattern. The speed difference is the trick, so name it "fast & slow".
- Q10: topo sort needs directed edges and an order. Two-way edges + "how many groups" → union-find.
- Rewind tags: 141 is tagged only `linked-list`. A fast & slow tag would fit too (not edited). 435 `intervals` is fine.
- ⚡ Preview: 2 of 3 at Level 2, never reached 3. The count resets at Level 3.
