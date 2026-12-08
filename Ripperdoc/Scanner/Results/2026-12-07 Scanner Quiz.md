---
title: 2026-12-07 Scanner Quiz
source: "[[Scanner Results]]"
tags: [ripperdoc, icebreaker, completed]
created: 2026-12-07
level: 1 — Street Kid
score: 7 / 9 (78%)
---

# Scanner Quiz — 2026-12-07

## Summary
- Level: 1 — Street Kid
- Score: 7 / 9 (78%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Problem (short) | Answer → Correct | Mark |
|---|---|---|---|---|
| 1 | Name it | Badge log, first ID seen twice, unsorted | two pointers: "in order" → hash set: seen before | ❌ |
| 2 | Name it | Deepest `{ }` block in a config file | stack: levels deep → stack (nesting) | ✅ |
| 3 | Rewind | [[3090. Maximum Length Substring With Two Occurrences]] | sliding window: substring + limit → sliding window | ✅ |
| 4 | Name it | Sorted prices, two items sum to gift card G, few variables | two pointers: sorted + pair → two pointers | ✅ |
| 5 | Multiple choice | Sorted shelf, first ID ≥ target, 10⁵ lookups | binary search: sorted + first ≥ → binary search | ✅ |
| 6 | Read the constraints | `n ≤ 3 000`, pairs summing to a multiple of 60 | O(n²), double loop fits → O(n²) fits; hash map of remainders best | ✅ |
| 7 | Confusables | Fewest consecutive stops with sum ≥ D, positives | two pointers (window reasoning) → sliding window | ❌ |
| 8 | Name it | Username is a rearrangement of a banned word | hash map: rearranging letters → hash map (anagram) | ✅ |
| 9 | Rewind | [[921. Minimum Add to Make Parentheses Valid]] | stack → stack | ✅ |
| 10 | ⚡ Preview | Count runs of P/L days (negatives) summing to exactly K | B) prefix sum + hash map → prefix sum + hash map | ✅ (not counted) |

## Missed → Review Queue
- Hash set vs two pointers — called "in order" (time order) sorted; seen-before → hash set
- Two pointers vs sliding window — gave window reasoning (consecutive + fewest) but named two pointers

## Notes
- Strongest: binary search, hash map counting, stack. Stack clue (nesting) given this time.
- Weakest: reaching for two pointers on unsorted data (Q1, Q7). "In order" ≠ sorted.
- Q4: sorted + pair was enough for ✅. Also say "few variables → O(1) space": that clue is what rules out the hash set.
- Q6: budget right; the deciding clue is the size of `n`, not "count pairs".
- Q2 and Q9: with one bracket type, a depth counter also works in O(1) space.
- Rewind tags look fine: 3090 `sliding-window`, 921 `stack`.
- ⚡ Preview hits 2 of 3 at this level.
