---
title: 2026-12-24 Regex Quiz
source: "[[Regex Results]]"
tags: [ripperdoc, regex, completed]
created: 2026-12-24
level: 4 — Merc
score: 7 / 9 (78%)
---

# Regex Quiz — 2026-12-24

## Summary
- Level: 4 — Merc
- Score: 7 / 9 (78%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Topic | Pattern / Concept | Mark |
|---|---|---|---|---|
| 1 | Match it | Required parts (review) | `^[0-9]+\.[0-9]{2}$` vs "7.5", "12", "12.50", ".99", "3.999", "100.00" | ✅ |
| 2 | Predict it | `-o` + `{n}` (review) | `grep -Eo '[0-9]{2}' <<< 'a1 b234 c56789'` → 23, 56, 78 | ✅ |
| 3 | Fix it | Literal `$` (review) | `^$[0-9]+$` → `^\$[0-9]+$` (wrote `^\$[0-9+$`: right idea, unclosed set) | 🟡 |
| 4 | Match it | `{n,}` | `^ab{2,}c$` vs "ac", "abc", "abbc", "abbbbc", "abcbc" | ✅ |
| 5 | Scenario | Syslog + `.*` (review) | `grep -E '^Dec +1 .*invalid user' auth.log` (wrote `"Dec +1 invalid user"`, no file: 0 lines) | ❌ |
| 6 | Write it | `{n,m}` vs `{n}` | `^\d{1,2}:\d{2}$` (wrote `\d{1,2}` for the minutes: lets "8:5" in) | 🟡 |
| 7 | Flavor check | Portability (review) | `^room \d{2}$` in GNU `grep -E` prints "room dd"; fix `[0-9]{2}` (after a follow-up) | ✅ |
| 8 | Read it | Combo | `^#?[A-Z_]+=.*$`, and why "PORT=" matches | ✅ |
| 9 | Write it | Escaping + `+` | `^Only \$\d+\?$` | ✅ |
| 10 | ⚡ Preview | Alternation | `^log\.(txt\|md)$` vs "log.txt", "log.md", "log.txt.md", "logtxt", "my log.txt" | ✅ |

## Missed → Review Queue
- Syslog scenario: ` +` handled the padding, but `.*` was missing between the day and the text, and so was the file name (Q5)
- "Exactly two" is `{2}`. `{1,2}` lets one digit through (Q6)
- Every `[` needs its `]`: `[0-9+$` is an error, not a pattern (Q3)

## Notes
- Fourth L4 session. 72% → 78%, so no level change.
- Cleared: `grep -o` keeps going after a match. Added to [[Netrunner/Quick Hacks/Regex|Regex Quick Hack]].
- `\$` was the right idea in Q3 and fully right in Q9, so it counts as a ✅.
- `\d` = "d" in GNU grep was right for the first time since it came back.
- Fourth ⚡ preview hit at L4 (4/4): eligible to level up early if the user wants to.
- Syslog has now been missed in 9 sessions. The padding is solid; the gap is `.*` and the file name.
