---
title: 2026-12-20 Regex Quiz
source: "[[Regex Results]]"
tags: [ripperdoc, regex, completed]
created: 2026-12-20
level: 4 — Merc
score: 6.5 / 9 (72%)
---

# Regex Quiz — 2026-12-20

## Summary
- Level: 4 — Merc
- Score: 6.5 / 9 (72%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Topic | Pattern / Concept | Mark |
|---|---|---|---|---|
| 1 | Match it | `?` | `^files?$` vs "file", "files", "filess", "fil", "Files" | ✅ |
| 2 | Match it | Sets (review) | `^[1-37]$` vs "1", "3", "2", "7", "5", "37" | ✅ |
| 3 | Write it | `+` | `^id[0-9]+$` | ✅ |
| 4 | Match it | `*` | `^go*l$` vs "gl", "gol", "goool", "gool!", "goal" (picked "gool!", "goal") | ❌ |
| 5 | Read it | Anchors (review) | `^[0-9]+$` = whole line digits; `[0-9]+$` = ends with digits | ✅ |
| 6 | Predict it | `-o` + `{n,m}` | `grep -Eo '[0-9]{2,3}' <<< 'a7 b42 c2077'` → 42, 207 (said "b42", "c2077") | ❌ |
| 7 | Flavor check | Portability (review) | `v\d+` fails in GNU `grep -E` → `v[0-9]+` | ✅ |
| 8 | Write it | Escaping repeats | `C\+\+` | ✅ |
| 9 | Scenario | Syslog padding (review) | `grep -Ec '^Dec  1 .*Failed password' auth.log` → 5 (wrote `" Dec +1 …"`: leading space, 0) | 🟡 |
| 10 | ⚡ Preview | Groups | `^(ab)+$` vs "ab", "abab", "abb", "aabb", "aba" | ✅ |

## Missed → Review Queue
- `*` = zero or more of the one char before it. Picked exactly the non-matches (Q4)
- `grep -o` prints only the matched part, not the whole word (Q6)
- `{2,3}` stops at 3, so "2077" gives "207" (Q6)
- Syslog: ` +` handled the padding, but a leading space before `Dec` gave 0 lines. Use `^` (Q9)

## Notes
- First L4 session. 72%, so no level change.
- Cleared: a set is one char (`[0-59]` ≠ "0 to 59"). Added to [[Netrunner/Quick Hacks/Regex|Regex Quick Hack]].
- Big step on syslog: `Dec +1` handles the padding. The only slip was the stray leading space.
- `?`, `+` and escaping repeats were all clean. `*` and `-o` are the gaps.
- First ⚡ preview hit at L4 (1/3).
