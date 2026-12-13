---
title: 2026-12-12 Regex Quiz
source: "[[Regex Results]]"
tags: [ripperdoc, regex, completed]
created: 2026-12-12
level: 3 — Gonk Slayer
score: 6.5 / 9 (72%)
---

# Regex Quiz — 2026-12-12

## Summary
- Level: 3 — Gonk Slayer
- Score: 6.5 / 9 (72%)
- Streak at level: 0
- Level change: none
- ⚡ Preview: 0 / 1 (not counted)

## Questions
| # | Type | Topic | Pattern / Concept | Mark |
|---|---|---|---|---|
| 1 | Match it | Shortcuts (review) | `x\d` vs "x7", "xy", "ax3b", "x 5" | ✅ |
| 2 | Match it | Shortcuts | `a\sb` vs "a b", "ab", "a_b", "a  b" | ✅ |
| 3 | Read it | Anchors (review) | `^\d$` = line is one digit (read as "starts and ends with a digit") | 🟡 |
| 4 | Match it | Shortcuts (review) | `x\wy` vs "x_y", "x y", "x-y", "x9y" | ✅ |
| 5 | Write it | Whole line (review) | `^v[0-9]$` (wrote `v\d`: hit "v12", "xv3", "v3 ") | ❌ |
| 6 | Read it | Blank lines | `^$` = empty line (after a follow-up) | ✅ |
| 7 | Fix it | Anchors | `^test$` too strict for "starts with" → `^test` | ✅ |
| 8 | Write it | Whole line | `^[a-z][0-9]$` | ✅ |
| 9 | Scenario | Syslog padding (review) | `grep -E '^Dec  2' auth.log` (wrote `^December\s2$`, unquoted, no file: 0 lines) | ❌ |
| 10 | ⚡ Preview | Repeats (review) | `^go+d$` vs "god", "good", "gd", "gogod" (picked god, gd, gogod) | ❌ |

## Missed → Review Queue
- `^\d$` read as "starts and ends with a digit". It's one digit and nothing else (Q3)
- "Exactly" with no `^…$` again: `v\d` hits "v12" and "xv3" (Q5)
- Syslog date: `$` on a line that keeps going, "December" for "Dec", `\s` for two spaces, no quotes or file (Q9)
- `+` again: `o+` needs at least one o and doesn't repeat "go" (Q10, preview)

## Notes
- Shortcuts clicked: `\d`, `\w` and `\s` were 3/3, including two review items.
- Anchors are mixed. `^test` vs `^test$` (Q7) and `^[a-z][0-9]$` (Q8) were right, but anchors got dropped on Q5 and added where they didn't belong on Q9.
- Habit to build: before using `$`, ask whether the pattern really runs to the end of the line.
- Tool quirk found while building questions: ugrep matches `\D\D` against "42" (the `\D` seems to count the line end). Python and GNU grep don't. Avoid `\D` with `grep` here for now.
