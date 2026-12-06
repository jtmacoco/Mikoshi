---
title: 2026-12-06 Regex Quiz
source: "[[Regex Results]]"
tags: [ripperdoc, regex, completed]
created: 2026-12-06
level: 1 — Street Kid
score: 7.5 / 9 (83%)
---

# Regex Quiz — 2026-12-06

## Summary
- Level: 1 — Street Kid
- Score: 7.5 / 9 (83%)
- Streak at level: 1
- Level change: none
- ⚡ Preview: 1 / 1 (not counted)

## Questions
| # | Type | Topic | Pattern / Concept | Mark |
|---|---|---|---|---|
| 1 | Match it | Match anywhere | `r.n` vs "bran", "grind", "iron", "rain" | ✅ |
| 2 | Match it | Case | `Dog` vs "Dogma", "hotDog", "DOG" | ✅ |
| 3 | Write it | Dot | `b.t` (vs "bt", "boat") | ✅ |
| 4 | Match it | Dot | `5.5` vs "505" (missed), "5..5" (picked) | ❌ |
| 5 | Write it | Escaping | `app\.js` | ✅ |
| 6 | Read it | Dot | `h..t` = h, two chars, t | ✅ |
| 7 | Match it | Case / `-i` | `grep -Ei 'run'` vs "Ruin" (picked) | 🟡 |
| 8 | Write it | Escaping | `a\.b\.c` | ✅ |
| 9 | Match it | Match anywhere | `end` vs "endless", "bend", "lender" | ✅ |
| 10 | ⚡ Preview | Sets | `b[aeiou]g` vs "baag", "bg" | ✅ |

## Missed → Review Queue
- `.` = exactly one char: counted "5..5" as a match for `5.5` (Q4)
- `.` matches digits too: missed "505" for `5.5` (Q4)
- `-i` ignores case only: picked "Ruin" for `run` (Q7)

## Notes
- Big jump from 50%. Matching inside longer strings is now consistent (Q1, Q2, Q7, Q9).
- `b.t` replaced the old `p*n` habit, and escaping stayed solid.
- The remaining weak spot is `.` in number strings. It's still one character, and that character can be a digit.
