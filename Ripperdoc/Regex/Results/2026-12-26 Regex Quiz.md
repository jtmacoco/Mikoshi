---
title: 2026-12-26 Regex Quiz
source: "[[Regex Results]]"
tags: [ripperdoc, regex, completed]
created: 2026-12-26
level: 4 — Merc
score: 8.5 / 9 (94%)
---

# Regex Quiz — 2026-12-26

## Summary
- Level: 4 — Merc
- Score: 8.5 / 9 (94%)
- Streak at level: 1
- Level change: none

## Questions
| # | Type | Topic | Pattern / Concept | Mark |
|---|---|---|---|---|
| 1 | Match it | `{n}` (review) | `^[A-Z]{2}-[0-9]{3}$` vs "NC-207", "NC-20", "N-207", "AV-004", "NC-2077", "XNC-207" | ✅ |
| 2 | Write it | `?` + `+` | `^-?\d+C$` | ✅ |
| 3 | Predict it | `-o` + `+` | `grep -Eo 'ab+' <<< 'abbb a ab bbab'` → abbb, ab, ab | ✅ |
| 4 | Scenario | Syslog + `.*` (review) | `grep -E 'Dec +2 .*Failed password' auth.log` → 1 line (tip: start with `^Dec`) | ✅ |
| 5 | Fix it | Escaping repeats | `^C++$` → `^C\+\+$` | ✅ |
| 6 | Read it | `+`, `?`, `{n,}` | `^[a-z]+_?[0-9]{2,}$`, and why "log_7" fails (after a follow-up) | ✅ |
| 7 | Flavor check | Portability (review) | `^unit-\d+$` in GNU `grep -E` prints "unit-d", "unit-dd"; fix `^unit-[0-9]+$` | ✅ |
| 8 | Write it | `\$`, `\.`, `{n}` | `^Cost: \$\d+\.\d{2}$` (wrote `\d{2,}`: lets "$5.000" in) | 🟡 |
| 9 | Scenario | Combo | `grep -E '" 4[0-9]{2} ' access.log` → 4 lines | ✅ |
| 10 | ⚡ Preview | Groups + alternation | `^(re\|un)?do(ne)?$` vs "do", "redo", "undone", "reundo", "done", "redon" | ✅ |

## Missed → Review Queue
- "Exactly two" is `{2}`. `{2,}` means two or more, so "$5.000" gets through (Q8)

## Notes
- Fifth L4 session. 78% → 94%, the first one over 80% at this level. One more levels up.
- Syslog scenario fully right for the first time after 9 misses: padding, `.*` and file name.
- Cleared: `\d` in GNU `grep -E`, `\$`, and required parts. The last two were right inside Q8, even though its `{2,}` slipped. Added `\$` and required parts to [[Netrunner/Quick Hacks/Regex|Regex Quick Hack]]; `\d` was already there.
- "Exactly n" was read correctly in Q1 but slipped when writing in Q8, so it stays at 0 ✅.
- Sets were closed properly in Q7 and Q9, so that item gets its first ✅.
- Fifth ⚡ preview hit at L4 (5/5): eligible to level up early if the user wants to.
