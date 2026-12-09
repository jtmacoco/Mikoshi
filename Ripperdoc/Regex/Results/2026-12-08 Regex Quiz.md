---
title: 2026-12-08 Regex Quiz
source: "[[Regex Results]]"
tags: [ripperdoc, regex, completed]
created: 2026-12-08
level: 2 — Punk
score: 8.5 / 9 (94%)
---

# Regex Quiz — 2026-12-08

## Summary
- Level: 2 — Punk
- Score: 8.5 / 9 (94%)
- Streak at level: 1
- Level change: none
- ⚡ Preview: 1 / 1 (not counted)

## Questions
| # | Type | Topic | Pattern / Concept | Mark |
|---|---|---|---|---|
| 1 | Match it | Sets | `b[aiu]g` vs "bog", "bg", "baig", "rebug" | ✅ |
| 2 | Match it | Dot (review) | `s.t` vs "s t", "cats tail", "s..t" | ✅ |
| 3 | Write it | Ranges | `id[0-9]` (wrote `id[1-9]`, missed "id0") | 🟡 |
| 4 | Match it | Negated | `p[^i]n` vs "p n", "pn", "open" | ✅ |
| 5 | Match it | Dot (review) | `1.3` vs "103", "13", "1..3", "x1-3y" | ✅ |
| 6 | Read it | Ranges | `[A-Z][0-9]` = one capital, then one digit | ✅ |
| 7 | Match it | Set = one char | `col[ou]r` vs "colour", "colur" | ✅ |
| 8 | Write it | Specials in sets | `v1[.-][0-9]` (vs "v1x2", "v12", "v1 2") | ✅ |
| 9 | Match it | Match anywhere (review) | `[0-9]x` vs "box2x", "x9" | ✅ |
| 10 | ⚡ Preview | Anchors | `^c[aou]t` vs "scot", "cute", "Cat" | ✅ |

## Missed → Review Queue
- `[0-9]` includes 0: wrote `[1-9]`, so "id0" didn't match (Q3)

## Notes
- Strong start at Level 2. Sets, negated sets and "one set = one char" all landed on the first try.
- Review items held up: dot with spaces and digits, and matching inside longer strings (Q2, Q5, Q9).
- Cleared: `.` = exactly one char, `.` matches digits. Both added to [[Netrunner/Quick Hacks/Regex|Regex Quick Hack]].
- Q8 tip: `v1[.-]2` is tighter if only a 2 is allowed.
