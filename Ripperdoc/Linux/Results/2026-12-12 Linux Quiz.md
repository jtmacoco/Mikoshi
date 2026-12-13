---
title: 2026-12-12 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-12-12
track: Main
level: 4 — Netrunner
score: 5.5 / 9 (61%)
---

# Linux Quiz — 2026-12-12

## Summary
- Track: Main
- Level: 4 — Netrunner
- Score: 5.5 / 9 (61%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Predict the output | Exit codes (review) | `false && … \|\| echo two` → `two`; `true \|\| echo three && echo four` → `four` | 🟡 |
| 2 | Write it | while read (review) | `while read -r line; do echo "pinging: $line"; done < hosts.txt` | 🟡 |
| 3 | Write it | Command substitution (review) | `count=$(wc -l < /etc/hosts); echo "lines: $count"` | ❌ |
| 4 | Write it | Loops (C-style) | `for ((i=1; i<=5; i++)); do echo "$i"; done` | ✅ |
| 5 | Fix it | Functions | `local name="$1"` (no spaces around `=`) | ✅ |
| 6 | Predict the output | case (review) | `red\|orange)` → `warm`; `*)` → `other` | ✅ |
| 7 | Write it | Conditionals + exit (review) | `if [ -f "$1" ]; then …; else …; exit 1; fi` | 🟡 |
| 8 | Write it | Arguments | `for a in "$@"; do echo "arg: $a"; done` | ✅ |
| 9 | Recall | Exit codes | `0` = success; `return 1` prints nothing; `return` vs `exit` | ❌ |
| 10 | ⚡ Preview (L5) | sed | `sed -i 's/false/true/g' config.txt` | ❌ |

## Missed → Review Queue
- `a && b || c`: line 2 said `three`. `true ||` skips the echo, status stays 0, so `&& echo four` runs
- `while read -r`: `read` was there this time, but closed the loop with `end` instead of `done`
- `$(cmd)`: `$(wc -l /etc/hosts)` again, so the file name gets in. Needed `< /etc/hosts`
- `exit 1` guard: `if`/`else`/`fi` was clean, but no `exit 1` in the failure branch
- `return 0` = success: skipped
- `sed -i 's/old/new/g'` (L5 preview): wrote `sed config.txt true false` (new)

## Notes
- Down from 72% to 61%. No streak change
- **Cleared:** `if [ -f file ]; then …; else …; fi` (✅ 12-08, ✅ 12-12) and `case … esac` (✅ 12-09, ✅ 12-12). Both added to the Linux Quick Hack (new Conditionals section)
- 1st ✅ since the miss: C-style `for ((…))` and `for a in "$@"`. Both were clean
- `while read`: the missing `read` is fixed, but `end` came back (same slip as the 12-08 file loop)
- `$(wc -l file)` vs `$(wc -l < file)`: 3rd session in a row with the same slip
- ⚡ Preview hits at L4: still 2
- Queue: 15 → 13 (2 cleared) → 14 (`sed -i` added) → 15 (`"$i"` unparked)
