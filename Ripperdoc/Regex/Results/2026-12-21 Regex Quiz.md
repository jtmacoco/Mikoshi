---
title: 2026-12-21 Regex Quiz
source: "[[Regex Results]]"
tags: [ripperdoc, regex, completed]
created: 2026-12-21
level: 4 — Merc
score: 7 / 9 (78%)
---

# Regex Quiz — 2026-12-21

## Summary
- Level: 4 — Merc
- Score: 7 / 9 (78%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Topic | Pattern / Concept | Mark |
|---|---|---|---|---|
| 1 | Match it | `*` (review) | `^ba*d$` vs "bd", "bad", "baad", "bead", "bads", "BAD" | ✅ |
| 2 | Write it | `{n}` | `^\d\d\d\d$` (noted `[0-9]` for GNU grep; tip: `^[0-9]{4}$`) | ✅ |
| 3 | Predict it | `-o` + `{n,m}` (review) | `grep -Eo '[0-9]{1,2}' <<< 'x5 y123'` → 5, 12, 3 (said "5, 12") | 🟡 |
| 4 | Read it | `+` + escaping | `^v[0-9]+\.[0-9]+$` = whole line v, digits, dot, digits (after a follow-up) | ✅ |
| 5 | Fix it | Escaping | `^[0-9]+.[0-9]+$` → `^[0-9]+\.[0-9]+$` | ✅ |
| 6 | Match it | `?` + `$` (review) | `colou?r$` vs "color", "colour ", "my colour", "colouur", "colr" | ✅ |
| 7 | Flavor check | Portability (review) | `^id=\d{3}$` in GNU `grep -E` matches "id=ddd" (said it fails; "id=3") | 🟡 |
| 8 | Scenario | Syslog padding (review) | `grep -Ec '^Dec  2 ' auth.log` → 4 | ❌ skip |
| 9 | Write it | `.*` + anchors | `^ERR.*\d$` | ✅ |
| 10 | ⚡ Preview | Alternation | `^(cat\|dog)s?$` vs "cat", "dogs", "cats", "catdog", "dog s", "cows" | ✅ |

## Missed → Review Queue
- `grep -o` keeps going after a match: the leftover "3" made its own match (Q3)
- `\d` in GNU `grep -E` doesn't fail. It quietly matches a plain "d", so `\d{3}` = "ddd" (Q7)
- Syslog padding: skipped (Q8)

## Notes
- Second L4 session. 72% → 78%, so no level change.
- Cleared: "ends with" keeps `$`, and a trailing space blocks `$`. Added to [[Netrunner/Quick Hacks/Regex|Regex Quick Hack]].
- `*` turned around (picked the matches this time). `-o` and `{n,m}` stopping at m were both right in Q3.
- Second ⚡ preview hit at L4 (2/3).
- Syslog padding has now been missed in 7 sessions. It's already in the Quick Hack.
