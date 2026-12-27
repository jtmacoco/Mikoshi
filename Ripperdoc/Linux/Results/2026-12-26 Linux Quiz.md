---
title: 2026-12-26 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-12-26
track: Main
level: 4 — Netrunner
score: 8 / 9 (89%)
---

# Linux Quiz — 2026-12-26

## Summary
- Track: Main
- Level: 4 — Netrunner
- Score: 8 / 9 (89%)
- Streak at level: 2
- Level change: ⬆️ up to 5 — Fixer

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Write it | Guard + exit (review) | `[ $# -ne 2 ]` usage + `[ ! -f "$1" ]` check, each with `exit 1` | ✅ |
| 2 | Predict the output | Functions (review) | `[ -f "$1" ]` then `echo` → function returns 0, so `found` prints | ✅ |
| 3 | Write it | case (review) | `case "$1" in debug\|d) …;; release\|r) …;; *) …; exit 1;; esac` | ✅ |
| 4 | Write it | C-style loop (review) | `for ((i = 0; i < 4; i++)); do echo "starting cpu$i"; done` | ✅ |
| 5 | Predict the output | Ranges (review) | `seq 2 3 10` → 2 5 8; `{0..8..4}` → 0 4 8; `{1..$n}` → `{1..3}` | ✅ |
| 6 | Write it | Infinite loop (review) | `while true; do if ping -c 1 mikoshi > /dev/null; then …; break; else sleep 2; fi; done` | 🟡 |
| 7 | Write it | Arguments (review) | `echo "checking $# files"`; `for f in "$@"; do du -h "$f"; done` | ✅ |
| 8 | Write it | Command substitution | `count=$(find src/ -type f -name "*.c" \| wc -l)` | 🟡 |
| 9 | Fix it | Functions (review) | `local file="$1"`; missing `; then`; call with no parentheses | ✅ |
| 10 | ⚡ Preview (L5) | sed | `sed -i 's/old/new/g' grub.cfg` | ❌ |

## Missed → Review Queue
- `> /dev/null`: left ping's output on screen; the loop itself was clean
- `src/` vs `/src`: leading `/` made it an absolute path, so the count would be 0 (same slip as 12-21)
- `sed -i` (L5 preview): skipped

## Notes
- Up from 83% to 89%, the best at Level 4. Streak 2/2, so level up to 5 — Fixer
- **Cleared:** `for ((…))`, `seq` / `{1..3}`, `while true` + `break` and `"$@"` / `$#`. All four added to the Linux Quick Hack (Loops)
- Q6 was graded 🟡 for the missing redirect. The `while true` + `break` part was right, so it counted as its second ✅
- 1st ✅ since the miss: guard + `exit 1` (after 8 misses), `case`, functions, `"$i"`
- Strong: loops, `case`, functions. Weak: small requirements when writing from scratch (redirect, shebang, path)
- Queue: 15 → 11 (4 cleared) → 13 (`> /dev/null`, `src/` vs `/src` added) → 15 (`tar -tf`, `grep -v '^$'` unparked)
