---
title: 2026-12-05 Regex Quiz
source: "[[Regex Results]]"
tags: [ripperdoc, regex, completed]
created: 2026-12-05
level: 1 — Street Kid
score: 4.5 / 9 (50%)
---

# Regex Quiz — 2026-12-05

## Summary
- Level: 1 — Street Kid
- Score: 4.5 / 9 (50%)
- Streak at level: 0
- Level change: none
- ⚡ Preview: 1 / 1 (not counted)

## Questions
| # | Type | Topic | Pattern / Concept | Mark |
|---|---|---|---|---|
| 1 | Match it | Dot | `h.t` vs "shot" (missed it) | 🟡 |
| 2 | Write it | Escaping | `v.\.2` (wrote `v1.[1-9]`) | ❌ |
| 3 | Read it | Escaping | `a\.b` vs "axb" | ✅ |
| 4 | Match it | Case | `Log` vs "blog Log" (missed it) | 🟡 |
| 5 | Write it | Dot | `p.n` (wrote `p*n`) | ❌ |
| 6 | Match it | Dot | `3.0` vs "30", "v3.0.1" | ❌ |
| 7 | Write it | Escaping | `notes\.md` | ✅ |
| 8 | Match it | Case / `-i` | `grep -Ei 'cat'` vs "scatter" (missed it) | 🟡 |
| 9 | Match it | Escaping | `1\.5` vs "11.55", "1.50" | ✅ |
| 10 | ⚡ Preview | Sets | `gr[ae]y` | ✅ |

## Missed → Review Queue
- Match anywhere: missed the string where the pattern sits inside a longer word (Q1 "shot", Q4 "blog Log", Q6 "v3.0.1", Q8 "scatter")
- `\.` for a literal dot: left the dot unescaped and hard-coded `v1` (Q2)
- `.` = exactly one char: counted "30" as a match for `3.0` (Q6)
- `.` not `*`: used `p*n` for "any one char" (Q5)

## Notes
- Escaping clicked once it was the focus (Q3, Q7, Q9 all ✅).
- Main weak spot is scanning the whole string. Slide the pattern along every position.
- `*` is a shell-glob habit. In regex it repeats the thing before it (Level 4).
