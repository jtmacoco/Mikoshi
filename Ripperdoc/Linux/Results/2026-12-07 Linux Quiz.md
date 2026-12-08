---
title: 2026-12-07 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-12-07
track: Main
level: 4 — Netrunner
score: 3.5 / 9 (39%)
---

# Linux Quiz — 2026-12-07

## Summary
- Track: Main
- Level: 4 — Netrunner
- Score: 3.5 / 9 (39%)
- Streak at level: 0 (≥80%) · 1 (<50%)
- Level change: none (one more session under 50% drops to Level 3)

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Predict the output | Exit codes | `false && echo A \|\| echo B` → `B`; `ls /nope; echo $?` → `2` | ❌ |
| 2 | Scenario | Processes (review) | `kill` = SIGTERM (15), `kill -9` = SIGKILL (9) | 🟡 |
| 3 | Write it | Loops (ranges) | `for i in {1..5}; do echo "Pass $i"; done` | 🟡 |
| 4 | Write it | Loops (review) | `for f in *.conf; do cp "$f" "$f.bak"; echo "backed up $f"; done` | ❌ |
| 5 | Predict the output | Functions | `local name` doesn't touch the global | ✅ |
| 6 | Write it | Command substitution (review) | `count=$(ls \| wc -l); echo "There are $count files"` | 🟡 |
| 7 | Write it | while loops | `while read -r line; do …; done < hosts.txt` | ❌ |
| 8 | Fix it | case | `;;` after each branch, `esac` not `done` | ❌ |
| 9 | Recall | Arguments | `$0` `$1` `$#` `$@` | ✅ |
| 10 | ⚡ Preview (L5) | find -exec | `find . -name "*.tmp" -exec rm {} \;` | 🟡 |

## Missed → Review Queue
- `&&` / `||`: answered with exit codes (`1`, `0`) instead of the echoed text (`B`, `C`); gave `15` for `$?`
- `kill`: commands and the "kernel removes it" reason were right, but no number for SIGTERM (15), and wrote `kill 4821 SIGTERM` (the name gets read as a PID)
- `"$i"`: wrote `"Pass {$1}"`, which is the wrong variable (`$1` = first script arg) with the braces outside the `$`
- `for f in *.conf`: skipped
- `$(cmd)`: `$( )` was right, but plain `wc` (needed `-l`) and `echo count` (needed `$count`)
- `while read -r line … done < file`: skipped (new)
- `case … esac`: skipped (new)
- `find -exec` (L5 preview): no `{} \;`

## Notes
- First session under 50% at Level 4. Next session under 50% drops back to Level 3
- Solid: `local` scope and positional args (`$0 $1 $# $@`)
- `kill` regressed from ✅ 12-05 to 🟡, so its ✅ count reset. The "why" (kernel) has stuck now. The missing piece is the number and flag syntax
- File loops have been missed in 5 sessions. They're already in the Linux Quick Hack, so this is a recall problem
- Q8 correction: bash allows leaving off the last `;;`, so there were 2 real bugs, not 3
- Queue went 15 → 20 (5 added, none cleared), so 5 were parked: `uname`, `bg`, `free -h`, `chown`, `$?`
