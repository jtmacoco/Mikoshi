---
title: 2026-12-09 Regex Quiz
source: "[[Regex Results]]"
tags: [ripperdoc, regex, completed]
created: 2026-12-09
level: 2 — Punk
score: 8 / 9 (89%)
---

# Regex Quiz — 2026-12-09

## Summary
- Level: 2 — Punk
- Score: 8 / 9 (89%)
- Streak at level: 2
- Level change: ⬆️ up to 3
- ⚡ Preview: 1 / 1 (not counted)

## Questions
| # | Type | Topic | Pattern / Concept | Mark |
|---|---|---|---|---|
| 1 | Match it | Sets | `h[aeu]t` vs "heat", "shut", "hot" | ✅ |
| 2 | Write it | Ranges (review) | `room[0-9]` (vs "room", "roomA", "Room3") | ✅ |
| 3 | Match it | Dot (review) | `a.b` vs "a b", "a  b", "xa-by" | ✅ |
| 4 | Match it | Negated | `x[^0-9]` vs "x", "box9z", "maxed" | ✅ |
| 5 | Read it | Ranges / match anywhere (review) | `[a-z][a-z][0-9]` = two lowercase, one digit, anywhere ("Rab7X") | ✅ |
| 6 | Match it | Case / `-i` (review) | `grep -Ei 'net'` vs "Ne t", "inNet", "nte" | ✅ |
| 7 | Match it | Specials in sets | `3[.]14` vs "3x14", "3..14" | ✅ |
| 8 | Write it | Negated | `b[^i]t` (wrote `b[a-z0-9]t`: missed "b t", matched "bit") | ❌ |
| 9 | Match it | Sets / match anywhere | `[aeiou]n` vs "tin", "nap", "snow", "bonus" | ✅ |
| 10 | ⚡ Preview | Anchors | `[0-9]$` vs "1test", "a1b", "v2.0.1" | ✅ |

## Missed → Review Queue
- `b[^i]t`: used a positive set for "anything except i", so it missed the space and let `i` in (Q8)

## Notes
- Leveled up after two sessions in a row at 80% or more (94% → 89%).
- Cleared: match anywhere, `-i` ignores case only, `.` matches a space. Added to [[Netrunner/Quick Hacks/Regex|Regex Quick Hack]].
- Q5: "starts/ends with" was about the match itself, not the line. Follow-up confirmed match anywhere.
- Next skill to build: reach for `[^x]` when the rule is "anything except x".
