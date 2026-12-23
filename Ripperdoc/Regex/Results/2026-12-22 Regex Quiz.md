---
title: 2026-12-22 Regex Quiz
source: "[[Regex Results]]"
tags: [ripperdoc, regex, completed]
created: 2026-12-22
level: 4 — Merc
score: 6.5 / 9 (72%)
---

# Regex Quiz — 2026-12-22

## Summary
- Level: 4 — Merc
- Score: 6.5 / 9 (72%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Topic | Pattern / Concept | Mark |
|---|---|---|---|---|
| 1 | Match it | `*` (review) | `^lo*p$` vs "lp", "lop", "loop", "lap", "loops", "looop" | ✅ |
| 2 | Write it | `{n,m}` | `^\d{2,4}$` (no tool named; tip: `[0-9]` for GNU `grep -E`) | ✅ |
| 3 | Predict it | `-o` + `{n,m}` (review) | `grep -Eo '[0-9]{1,3}' <<< 'k7 m20 z4815'` → 7, 20, 481, 5 | ✅ |
| 4 | Fix it | Escaping repeats | `^ready?$` → `^ready\?$` | ✅ |
| 5 | Read it | `{n,}` + `+` | `^[A-Z]{2,}-[0-9]+$` (after a follow-up: "NC-" fails, `+` needs a digit) | ✅ |
| 6 | Scenario | Syslog padding (review) | `grep -E '^Dec +1 .*Accepted' auth.log` (wrote `grep -Ec "Dec +2"`: wrong day, no "Accepted", counts, no file) | ❌ |
| 7 | Match it | Combo | `^v[0-9]+\.?[0-9]*$` vs "v2", "v2.0", "v2.", "v.5", "v20", "v10.4.1" | ✅ |
| 8 | Flavor check | Portability (review) | `^port \d+$` in GNU `grep -E` prints "port d", "port ddd" (said it fails; fix was right) | 🟡 |
| 9 | Write it | Escaping + `{n}` | `^\$\d+\.\d{2}$` (wrote `^$\d+\.?\d*$`: 0 matches) | ❌ |
| 10 | ⚡ Preview | Groups | `^(ha){2,3}!?$` vs "ha", "haha", "haaa", "hahaha!", "hahahaha", "haha!!" | ✅ |

## Missed → Review Queue
- Syslog scenario: ` +` handled the padding, but the rest of the command was missing: right day, `.*Accepted`, file name (Q6)
- `\d` in GNU `grep -E`: still "it fails". It quietly matches a plain "d" (Q8)
- A real dollar sign is `\$`. A bare `$` is always the end of the line (Q9)
- `\.?\d*` makes the dot and cents optional, so "$12" would get through. Required parts need `\.\d{2}` (Q9)

## Notes
- Third L4 session. 78% → 72%, so no level change.
- Cleared: `*` = zero or more, `-o` prints only the match, and `{n,m}` stops at m. Added to [[Netrunner/Quick Hacks/Regex|Regex Quick Hack]].
- The leftover digit in `-o` was right this time.
- Third ⚡ preview hit at L4 (3/3): eligible to level up early if the user wants to.
- The user types `\d` because it's faster. Write it questions now say up front when GNU grep is the target.
- Syslog padding has now been missed in 8 sessions, but the spacing itself was right.
