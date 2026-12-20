---
title: 2026-12-19 Regex Quiz
source: "[[Regex Results]]"
tags: [ripperdoc, regex, completed]
created: 2026-12-19
level: 3 — Gonk Slayer
score: 7.5 / 9 (83%)
---

# Regex Quiz — 2026-12-19

## Summary
- Level: 3 — Gonk Slayer
- Score: 7.5 / 9 (83%)
- Streak at level: 2
- Level change: ⬆️ up to 4

## Questions
| # | Type | Topic | Pattern / Concept | Mark |
|---|---|---|---|---|
| 1 | Match it | Anchors (review) | `end$` vs "end", "the end", "end ", "ending", "weekend" | ✅ |
| 2 | Match it | Sets (review) | `^[0-59]$` vs "0", "5", "9", "7", "59", "45" | ✅ |
| 3 | Read it | Shortcuts + anchors | `^\W` = starts with a non-word char (after a follow-up) | ✅ |
| 4 | Match it | Shortcuts (review) | `a\wb` vs "a-b", "a_b", "a b", "a9b", "aXb", "ab" | ✅ |
| 5 | Write it | Whole line | `^key=\d$` | ✅ |
| 6 | Fix it | Anchors | `^[0-9][0-9]$` for "ends with" → `[0-9][0-9]$` (dropped the `$` too) | 🟡 |
| 7 | Scenario | Syslog padding (review) | `grep -E '^Dec  1 10' auth.log` (wrote `"Dec 1 10:\d\d-10:59"`: one space, `\d`, range as text, 0 lines) | ❌ |
| 8 | Predict it | Shortcuts (review) | `x\S1` on "x-1", "x 1", "x1", "x_1" | ✅ |
| 9 | Flavor check | Portability | `a\wb`, `a\sb`, `v[0-9]` work in GNU `grep -E`; `v\d` doesn't | ✅ |
| 10 | ⚡ Preview | Repeats (review) | `^ab+c$` vs "abc", "abbbc", "ac", "ababc", "abcc" | ✅ |

## Missed → Review Queue
- "Ends with" still needs `$`. Also read `^[0-9][0-9]$` as "starts and ends with a digit", but it means the whole line is two digits (Q6)
- Syslog padding again: one space in `Dec 1`. Also wrote `-10:59` as if regex could do a time range (Q7)
- `\d` in GNU `grep -E` turns into a plain "d", even though Q9 got this right (Q7)

## Notes
- Two sessions in a row at ≥80% (83%, 83%). Leveled up to Level 4 — Merc. Read [[L4 Repeats]] before the next quiz.
- Cleared: `+` repeats one thing, `\w` has no space or punctuation, and `\S` = not whitespace. All three went into the [[Netrunner/Quick Hacks/Regex|Regex Quick Hack]].
- Q7 didn't show a sample line from `auth.log`, and the user pointed that out. From now on, scenario questions show a full line with the spaces marked.
- Syslog padding has now been missed in 5 sessions.
