---
title: 2026-12-12 Scanner Quiz
source: "[[Scanner Results]]"
tags: [ripperdoc, icebreaker, completed]
created: 2026-12-12
level: 2 — Punk
score: 8 / 9 (89%)
---

# Scanner Quiz — 2026-12-12

## Summary
- Level: 2 — Punk
- Score: 8 / 9 (89%)
- Streak at level: 1
- Level change: none

## Questions
| # | Type | Problem (short) | Answer → Correct | Mark |
|---|---|---|---|---|
| 1 | Name it | Step counts, 10⁵ "day i..j total" queries | prefix sum: total from i to j → prefix sum: many range queries | ✅ |
| 2 | Rewind | [[347. Top K Frequent Elements]] | heap: k most frequent → hash map count + heap of size k (bucket sort also works) | ✅ |
| 3 | Name it | Seed + `f(x)` sequence, revisits a value?, O(1) memory | fast & slow: revisits + constant memory → fast & slow (Floyd) | ✅ |
| 4 | Confusables | Average salary per org-chart level | BFS: by level → BFS | ✅ |
| 5 | Name it | Top 25 of 5 × 10⁶ users by minutes | heap: k ≪ n, O(n log k) (after follow-up) → min-heap of size k | ✅ |
| 6 | Name it | Merge overlapping busy blocks, unsorted | intervals: start/end + overlap → intervals (sort by start) | ✅ |
| 7 | Odd one out | Middle node / cycle start / duplicate in 1..n / reverse list | C, fast & slow → D, in-place reversal (A, B, C are fast & slow) | ❌ |
| 8 | Rewind | [[543. Diameter of Binary Tree]] | tree DFS: depends on subtree heights → tree DFS | ✅ |
| 9 | Name it | Longest stretch of a message with no repeated char | sliding window: contiguous + no repeats → sliding window + set | ✅ |
| 10 | ⚡ Preview | Compile order with "needs X first" deps | C) topo sort → topo sort | ✅ (not counted) |

## Missed → Review Queue
- Fast & slow in disguise: array values point to indices (find the duplicate in 1..n). Picked it as the odd one out when it was the same pattern as A and B

## Notes
- First session ≥ 80% at Level 2. Streak is 1 of 2.
- Cleared: "longest substring → contiguous → window" (✅ 2026-12-10 and today).
- First ✅ toward clearing: heap vs sort, prefix sum range queries, fast & slow loop, and BFS per layer.
- Q5: "k ≪ n" came out only after a follow-up. Lead with it.
- Q1: also name "10⁵ queries". That's what makes prefix sum beat summing each range.
- Q7: in odd one out, look for the one that *doesn't* share the pattern. Reversal moves one pointer forward and rewires links.
- Rewind tags: 347 is tagged only `hashtable`. A `heap` tag would fit too (not edited). 543 `trees` is fine.
- ⚡ Preview hits: 2 of 3 at Level 2.
