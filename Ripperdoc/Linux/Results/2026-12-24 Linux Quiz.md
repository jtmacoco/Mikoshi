---
title: 2026-12-24 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-12-24
track: Main
level: 4 — Netrunner
score: 7.5 / 9 (83%)
---

# Linux Quiz — 2026-12-24

## Summary
- Track: Main
- Level: 4 — Netrunner
- Score: 7.5 / 9 (83%)
- Streak at level: 1
- Level change: none (streak 1/2)

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Write it | Loops over files (review) | `for file in build/*.o; do echo "size of: $file"; size "$file"; done` | ✅ |
| 2 | Predict the output | Exit codes (review) | missing file → `B`; `true \|\| C && D` → `D`; `false && E \|\| F && G` → `F`, `G` | ✅ |
| 3 | Write it | Guard + exit (review) | `[ $# -ne 1 ]` usage + `[ ! -f "$1" ]` check, each with `exit 1` | 🟡 |
| 4 | Write it | Infinite loop | `while true; do if grep -q "login:" serial.log; then …; break; else sleep 1; fi; done` | ✅ |
| 5 | Write it | Functions | `need_cmd() { if command -v "$1" > /dev/null; then …; return 0; else …; return 1; fi; }` | 🟡 |
| 6 | Predict the output | Arguments | `"debug build" -s "my disk.img"` → `3`, `my disk.img`, then one line per argument | ✅ |
| 7 | Write it | case | `case "$1" in start\|up) …;; stop) …;; *) …; exit 1;; esac` | 🟡 |
| 8 | Predict the output | `${var}` braces (review) | `"$os_$rel"` → `12`; `"${os}_$rel"` → `arch_12`; `"$os.$rel"` → `arch.12`; single quotes stay literal | ✅ |
| 9 | Fix it | `"$var"` quoting (review) | `mkdir $dir` makes two folders; quote `"$dir"` in `mkdir` and `[ -d ]` | ✅ |
| 10 | ⚡ Preview (L5) | find -exec | `find logs/ -name "*.log" -exec rm {} \;` | ✅ |

## Missed → Review Queue
- Guard + `exit 1`: logic right, but no closing `"` after `<image>` (same slip as 12-22); no shebang
- Functions: `cmmand` typo, so the check always fails; `echo "ok"` left out the name; bare `$1`; no `{ }` (runs with a single `if`, breaks with more)
- `case … esac`: syntax clean, but no `exit 1` in the `*)` branch

## Notes
- Up from 78% to 83%, the first 80%+ at Level 4. Streak 1/2
- **Cleared:** `for f in *.c` (after 9 misses), `a && b || c`, `${var}` braces and `"$var"` vs bare `$var`, all ✅ 12-22 or 12-20 and ✅ today
- 1st ✅ since the miss: `while true` + `break`, `"$@"` / `$#`, `find -exec`
- Strong: file loops, exit codes, quoting. Weak: small details when writing from scratch (closing quote, typos, `exit 1`)
- ⚡ Preview hits at L4: 3, so an early level up is on the table
- Linux Quick Hack: added rows for `&& … ||`, `${var}` braces and quoting. The file loop was already there
- Queue: 15 → 11 (4 cleared) → 15 (`for ((…))`, `sed -i`, `"$i"`, `awk` unparked)
