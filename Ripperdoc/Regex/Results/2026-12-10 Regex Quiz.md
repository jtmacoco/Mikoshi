---
title: 2026-12-10 Regex Quiz
source: "[[Regex Results]]"
tags: [ripperdoc, regex, completed]
created: 2026-12-10
level: 3 — Gonk Slayer
score: 4.5 / 9 (50%)
---

# Regex Quiz — 2026-12-10

## Summary
- Level: 3 — Gonk Slayer
- Score: 4.5 / 9 (50%)
- Streak at level: 0
- Level change: none
- ⚡ Preview: 0.5 / 1 (not counted)

## Questions
| # | Type | Topic | Pattern / Concept | Mark |
|---|---|---|---|---|
| 1 | Match it | Anchors | `^cat` vs "scatter", "catalog", " cat" | ✅ |
| 2 | Write it | Negated (review) | `m[^a]p` (vs "map", "mp") | ✅ |
| 3 | Match it | Shortcuts | `\d\d` vs "a42", "4 2", "x9y8" (skipped) | ❌ |
| 4 | Read it | Anchors | `^\w$` = whole line is one word char (read `^`/`$` as word start/end) | ❌ |
| 5 | Write it | Ranges (review) | `v[0-9]` (vs "v", "vx", "V3") | ✅ |
| 6 | Match it | Shortcuts | `a\wb` vs "a_b", "a b", "a.b" (picked "a b") | 🟡 |
| 7 | Match it | Two jobs of `^` | `^[^0-9]` vs "3cats", " 3cats", "" | ✅ |
| 8 | Write it | Whole line | `^id[0-9]$` (wrote `id[0-9]`: hit "id42", "xid3", "id3 ") | ❌ |
| 9 | Scenario | Syslog padding | `grep -E '^Dec  1' auth.log` (wrote `^Dec[0-9]$`: 0 lines) | ❌ |
| 10 | ⚡ Preview | Repeats | `^ab+$` vs "ab", "abbb", "abab" (picked "abab") | 🟡 |

## Missed → Review Queue
- `\d` = one digit, same as `[0-9]` (skipped Q3)
- `^` and `$` are start/end of the **line**, not of a word; `^\w$` = one-char line (Q4)
- `\w` is letters, digits and `_` only. No space (Q6)
- "Exactly" means wrap in `^…$`; without it `id[0-9]` hits "id42" and "xid3" (Q8)
- Syslog days pad to two spaces: `^Dec  1`, no `$`, quote the pattern (Q9)
- `+` repeats only the one thing before it: `ab+` ≠ "abab" (Q10, preview)

## Notes
- First session at Level 3. Started without knowing `\d`: reread [[L3 Shortcuts and Anchors]] before the next run.
- Cleared: `[0-9]` includes 0. Added to [[Netrunner/Quick Hacks/Regex|Regex Quick Hack]].
- Anchors at the start were solid (Q1, Q7). The gap is using `$` and `^…$` together.
- Asked whether `v\d` works: yes, except in plain GNU `grep -E`.
