---
title: 2026-12-21 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-12-21
track: Main
level: 4 — Netrunner
score: 5 / 9 (56%)
---

# Linux Quiz — 2026-12-21

## Summary
- Track: Main
- Level: 4 — Netrunner
- Score: 5 / 9 (56%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Write it | Loops over files (review) | `for f in arch/x86_64/*.asm; do echo "assembling: $f"; nasm -f elf64 "$f"; done` | 🟡 |
| 2 | Predict the output | Exit codes (review) | `grep -q … && A \|\| B` → `A`; `false \|\| echo C && echo D` → `C`, `D`; `true \|\| E && F \|\| G` → `F` | ❌ |
| 3 | Write it | Guard + exit (review) | `[ $# -ne 1 ]` usage + `[ ! -f "$1" ]` check, each with `exit 1` | 🟡 |
| 4 | Write it | case | `case "$1" in qemu\|q) …;; debug) …;; *) …; exit 1;; esac` | 🟡 |
| 5 | Write it | while loops | `while true; do if grep -q "BOOT OK" serial.log; then …; break; fi; sleep 1; done` | 🟡 |
| 6 | Predict the output | `${var}` braces | `"$arch_$ver"` → `64`; `"${arch}_${ver}"` → `x86_64`; `"$arch-$ver"` → `x86-64` | ❌ |
| 7 | Recall | Arguments | `"arch x86" -j 8` → `$#` = 3, `$2` = `-j`, `"$@"` loop = 3 lines | ✅ |
| 8 | Fix it | Counters | `<=` → `-le`; `n = n + 1` → `((n++))` | ✅ |
| 9 | Predict the output | `$?` | `ls /nope` → `a: 2`; `b: 0`; `grep -q … \|\| echo` → `c: 0` | ✅ |
| 10 | ⚡ Preview (L5) | find -exec | `find build/ -name '*.o' -exec rm {} \;` / `{} +` | ❌ |

## Missed → Review Queue
- `for f in *.c`: leading `/` in `/arch/x86_64/*.asm` makes it an absolute path; bare `$file` for nasm
- `a && b || c`: missed `D` on line 2 (`echo C` succeeds, so `&&` runs); added `G` on line 3 (`echo F` succeeded, so `||` skips)
- Guard + `exit 1`: used `-n "$1"` (true when an argument *is* given) instead of `$# -ne 1`; `"…<image">` closes the quote before `>`
- `case … esac`: unclosed quote after `qemu`, no `esac`, literal `<arg>` instead of `$1`
- `while true` + `break`: `grep "BOOT OK"` with no file name, so it reads stdin
- `${var}` braces: said `"$arch_$ver"` and `"$arch-$ver"` are empty (`64` and `x86-64`)
- `find -exec` (L5 preview): `-exec rm` with no `{} \;`; didn't answer `+`

## Notes
- Down from 61% to 56%. No streak change
- **Cleared:** `((counter++))` (✅ 12-18, ✅ 12-21) and `$?` (✅ 12-18, ✅ 12-21). Both added to the Linux Quick Hack (Loops and Conditionals)
- 1st ✅ since the miss: `"$@"` / `$#` (Q7, all three parts clean)
- Real progress on writing control flow: `case` and `while true` were both skipped or far off last time, and now only small syntax slips are left
- `find -exec` got `-name` and the `-` on `-exec` right this time; only `{} \;` is missing
- ⚡ Preview hits at L4: still 2
- Queue: 15 → 13 (2 cleared) → 15 (`cp file{,.bak}` and `for ((…))` unparked)
