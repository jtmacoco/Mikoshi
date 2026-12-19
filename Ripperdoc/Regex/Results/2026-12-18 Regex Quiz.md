---
title: 2026-12-18 Regex Quiz
source: "[[Regex Results]]"
tags: [ripperdoc, regex, completed]
created: 2026-12-18
level: 3 — Gonk Slayer
score: 7.5 / 9 (83%)
---

# Regex Quiz — 2026-12-18

## Summary
- Level: 3 — Gonk Slayer
- Score: 7.5 / 9 (83%)
- Streak at level: 1
- Level change: none

## Questions
| # | Type | Topic | Pattern / Concept | Mark |
|---|---|---|---|---|
| 1 | Match it | Shortcuts (review) | `x\Sy` vs "x y", "x.y", "xy", "x9y", "x  y", "x_y" | ✅ |
| 2 | Read it | Shortcuts + anchors | `^\s` = line starts with whitespace (said "a space") | ✅ |
| 3 | Match it | Shortcuts (review) | `\w\W\w` vs "a-b", "a_b", "a b", "ab", "9.9", "a--b" | ✅ |
| 4 | Write it | Whole line (review) | `^\d\d\d$` | ✅ |
| 5 | Predict it | Anchors | `ok$` on "ok", "ok!", "book", "ok " (also printed "ok ") | 🟡 |
| 6 | Fix it | Shortcuts | `^\d\w$` → `^\w\d$` (noted `\w` includes digits) | ✅ |
| 7 | Scenario | Syslog padding (review) | `grep -E '^Dec  1 08' auth.log` (wrote `"Dec 1 08:[0-59]"`: one space, 0 lines) | ❌ |
| 8 | Match it | Anchors (review) | `^\d$` vs "7", "77", "a7", "7 is a digit", " 7", "0" | ✅ |
| 9 | Write it | Whole line | `^port\s\d$` | ✅ |
| 10 | ⚡ Preview | Repeats (review) | `^ha+$` vs "ha", "haaa", "h", "haha", "hha", "haa!" | ✅ |

## Missed → Review Queue
- `$` is the very end of the line: a trailing space blocks it, so `ok$` misses "ok " (Q5)
- Syslog padding again: one space in `Dec 1`, so 0 lines. Quotes and file were right this time (Q7)
- `[0-59]` is one char (0–5 or 9), not "0 to 59" (Q7)

## Notes
- Best L3 score so far (50% → 72% → 78% → 83%). First session at ≥80%: one more and you level up.
- Cleared: `^`/`$` are line edges, "exactly" = `^…$`, and `\d` = one digit. The last two went into the [[Netrunner/Quick Hacks/Regex|Regex Quick Hack]].
- First clean `+` preview, and capital shortcuts (`\S`, `\W`) were 2/2.
- Q6 was worded badly at first (Claude left a stray line in). The question was restated before it was answered.
