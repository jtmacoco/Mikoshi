---
title: 2026-12-13 Regex Quiz
source: "[[Regex Results]]"
tags: [ripperdoc, regex, completed]
created: 2026-12-13
level: 3 — Gonk Slayer
score: 7 / 9 (78%)
---

# Regex Quiz — 2026-12-13

## Summary
- Level: 3 — Gonk Slayer
- Score: 7 / 9 (78%)
- Streak at level: 0
- Level change: none
- ⚡ Preview: 0 / 1 (not counted)

## Questions
| # | Type | Topic | Pattern / Concept | Mark |
|---|---|---|---|---|
| 1 | Match it | Anchors (review) | `^\d\d$` vs "42", "421", "4 2", "x42", "07" | ✅ |
| 2 | Match it | Shortcuts | `a\Sb` vs "a b", "a-b", "ab", "a_b", "a  b" (picked "a b") | ❌ |
| 3 | Write it | Whole line (review) | `^port\d$` | ✅ |
| 4 | Read it | Two jobs of `^` | `^[^#]` = line doesn't start with # | ✅ |
| 5 | Match it | Shortcuts (review) | `\w\w\w` vs "a_1", "ab c", "--x--", "Hey!" (added "--x--") | 🟡 |
| 6 | Write it | Negated (review) | `c[^o]t` | ✅ |
| 7 | Flavor check | Portability | `grep -E 'v\d'` fails → `v[0-9]` | ✅ |
| 8 | Fix it | Escaping + anchors | `.log$` → `\.log$` | ✅ |
| 9 | Scenario | Syslog padding (review) | `grep -E "Dec\s12"` (pattern works, no file named, no `^`) | 🟡 |
| 10 | ⚡ Preview | Repeats (review) | `^x+y$` vs "xy", "xxxy", "y", "xyxy", "xyy" (picked xy, xyy) | ❌ |

## Missed → Review Queue
- `\S` = anything except whitespace. Read it as a space (Q2)
- `\w\w\w` needs three word chars in a row. `-` isn't one (Q5)
- Syslog scenario: right pattern, but no file named (Q9)
- `+` again: applied it to the `y` instead of the `x` before it (Q10, preview)

## Notes
- Best L3 score so far (50% → 72% → 78%). Two points short of the 80% line.
- Cleared: "anything except x" = `[^x]`. Added to [[Netrunner/Quick Hacks/Regex|Regex Quick Hack]].
- Anchors clicked: `^\d\d$`, `^port\d$` and `\.log$` were all right, and the stray `$` from earlier syslog answers is gone.
- Capital shortcuts (`\S`, `\W`, `\D`) are the new gap.
- About the 2026-12-12 tool quirk: in Claude's shell, `grep` is a ugrep wrapper. Real GNU grep (`command grep`) behaves normally.
