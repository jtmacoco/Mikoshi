---
title: 2026-12-29 Regex Quiz
source: "[[Regex Results]]"
tags: [ripperdoc, regex, completed]
created: 2026-12-29
level: 5 — Solo
score: 7 / 9 (78%)
---

# Regex Quiz — 2026-12-29

## Summary
- Level: 5 — Solo
- Score: 7 / 9 (78%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Topic | Pattern / Concept | Mark |
|---|---|---|---|---|
| 1 | Match it | Groups + `{n,}` | `^(ha){2,}$` vs "ha", "haha", "hahah", "ahaha", "hahahaha", "hahaha!" | ✅ |
| 2 | Fix it | Greedy (review) | `<.*>` → `<[^>]*>` (wrote `<[^>]>` after a follow-up: works on the one-letter tags given) | ✅ |
| 3 | Read it | OR + anchors (review) | `^tmp\|log$` = starts with tmp OR ends with log | ✅ |
| 4 | Predict it | Lazy (review) | `grep -Po '\(.*?\)' <<< 'f(x) + g(yy) - h(z)'` → (x), (yy), (z) | ✅ |
| 5 | Write it | Word boundaries | `\blog\b` (wrote `(log)`: also hits "login", "catalog", "log_2", "blogs") | ❌ |
| 6 | Scenario | Groups + OR | `(Failed\|Accepted) password for (root\|jackie) from ` on auth.log (left out the second `)`: grep error) | 🟡 |
| 7 | Match it | Group + `*` | `^v[0-9]+(\.[0-9]+)*$` vs "v2", "v2.0", "v2.0.1", "v2.", "v.1", "v20.1x" (missed "v2") | 🟡 |
| 8 | Scenario | OR + `-o` + greedy (review) | `grep -oE '"(GET\|POST\|PUT\|DELETE) [^"]*"' access.log` → 12 lines | ✅ |
| 9 | Write it | OR + `\b` | `\b(cat\|cats\|dog\|dogs)\b` | ✅ |
| 10 | ⚡ Preview | Backreferences | `([a-z0-9])\1` vs "noon", "level", "abab", "pass", "1001", "aba" (said "abab", missed "pass") | ❌ |

## Missed → Review Queue
- Whole word needs `\b` on both sides. `( )` only groups, so `(log)` is the same as `log` (Q5)
- Every `(` needs its `)`, or grep stops with "Unmatched (" (Q6)
- `*` on a group allows zero copies, so `^v[0-9]+(\.[0-9]+)*$` also matches "v2" (Q7)
- ⚡ `([a-z])\1` is a doubled letter. "abab" slipped again (Q10)

## Notes
- Second L5 session. 72% → 78%, one half mark short of 80%.
- All three greedy/lazy/OR review items that slipped on 2026-12-28 were right this time, so each gets its first ✅.
- Cleared: "only the match" needs `grep -o`. It was already in [[Netrunner/Quick Hacks/Regex|Regex Quick Hack]].
- `\b` was right in Q9, but straight after seeing the answer in Q5, so it stays at 0 ✅.
- `*` allowing zero is now at 3 misses. This one hid in a repeated group instead of a single character.
