---
title: 2026-12-07 Regex Quiz
source: "[[Regex Results]]"
tags: [ripperdoc, regex, completed]
created: 2026-12-07
level: 1 — Street Kid
score: 8 / 9 (89%)
---

# Regex Quiz — 2026-12-07

## Summary
- Level: 1 — Street Kid
- Score: 8 / 9 (89%)
- Streak at level: 2 (reset after level up)
- Level change: ⬆️ up to 2 — Punk
- ⚡ Preview: 1 / 1 (not counted)

## Questions
| # | Type | Topic | Pattern / Concept | Mark |
|---|---|---|---|---|
| 1 | Match it | Dot | `m.p` vs "m p" (missed the space) | 🟡 |
| 2 | Match it | Case / `-i` | `grep -Ei 'ten'` vs "T e n", "teen", "OFTEN" | ✅ |
| 3 | Write it | Escaping | `log\..` (vs "log.", "logx1") | ✅ |
| 4 | Match it | Dot | `2.0` vs "20", "2..0", "220", "v12a0" | ✅ |
| 5 | Read it | Escaping | `\.c.` = literal dot, c, any one char | ✅ |
| 6 | Write it | Case | `Tag` (vs "tag", "TAG", "T ag") | ✅ |
| 7 | Match it | Match anywhere | `a.e` vs "area" (missed it) | 🟡 |
| 8 | Match it | Escaping | `\.\.` vs "a.b.c", ". ." | ✅ |
| 9 | Write it | Dot | `id=.` (vs "id=", "id:7") | ✅ |
| 10 | ⚡ Preview | Sets | `p[aeo]t` vs "pit", "paot", "pt" | ✅ |

## Missed → Review Queue
- `.` matches a space too: missed "m p" for `m.p` (Q1)
- Match anywhere: missed "area" for `a.e`: **are** fits at the very start (Q7)

## Notes
- Leveled up after two sessions in a row at 80% or more (83% → 89%).
- `.` in number strings is fixed (Q4 ✅ on both "exactly one" and "digits").
- Cleared: `\.` for a literal dot, `.` not `*`. Both added to [[Netrunner/Quick Hacks/Regex|Regex Quick Hack]].
- Still slips: what "any character" covers (spaces), and checking every starting position.
