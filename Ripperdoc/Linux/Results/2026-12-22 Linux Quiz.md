---
title: 2026-12-22 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-12-22
track: Main
level: 4 — Netrunner
score: 7 / 9 (78%)
---

# Linux Quiz — 2026-12-22

## Summary
- Track: Main
- Level: 4 — Netrunner
- Score: 7 / 9 (78%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Write it | Loops over files (review) | `for file in src/*.c; do echo "checking: $file"; gcc -fsyntax-only "$file"; done` | ✅ |
| 2 | Predict the output | Exit codes (review) | `mkdir … && A \|\| B && C` → `A`, `C`; missing file → `E`; `true && false \|\| F && G` → `F`, `G` | ✅ |
| 3 | Write it | Guard + exit (review) | `[ $# -ne 1 ]` usage + `[ ! -d "$1" ]` check, each with `exit 1` | 🟡 |
| 4 | Fix it | case | `;` → `;;` after a branch, `done` → `esac` | ✅ |
| 5 | Write it | while loops | `while read -r line; do echo "module: $line"; done < modules.txt` | ✅ |
| 6 | Predict the output | `${var}` braces + quoting | `"$name_$ver.img"` → `6.img`; `"${name}_$ver.img"` → `kernel_6.img`; single quotes stay literal | ✅ |
| 7 | Write it | Functions | `check_file() { if [ -f "$1" ]; then …; return 0; else …; return 1; fi; }` | 🟡 |
| 8 | Predict the output | Arguments | `-m "512 M" kernel.iso` → `3`, `512 M`, then `[-m]`, `[512 M]`, `[kernel.iso]` | 🟡 |
| 9 | Write it | Infinite loop | `while true; do if [ -f serial.log ]; then …; break; else sleep 1; fi; done` | 🟡 |
| 10 | ⚡ Preview (L5) | Brace expansion | `cp linker.ld{,.bak}`; `mkdir -p iso/{boot,modules,docs}` | ❌ |

## Missed → Review Queue
- Guard + `exit 1`: `$# -ne 1` right, but no closing `"` after `<dir>`; bare `$1` in `[ ]`
- Functions (unparked): no `return 1`, so the function always reports success; no `{ }` around the body
- `"$@"` / `$#`: count and grouping right, but printed the quotes (`"512 M"` instead of `512 M`)
- `while true` + `break`: logic right, missing `do` and `; then`
- `cp file{,.bak}` (L5 preview): skipped

## Notes
- Up from 56% to 78%, the best since 2026-12-13. Half a point short of 80%, so no streak
- 1st ✅ since the miss: `for f in *.c`, `a && b || c`, `case` and `${var}` braces
- Nothing cleared this session
- Strong: file loops, exit codes. Weak: small syntax when writing from scratch (closing quote, `do`, `then`)
- ⚡ Preview hits at L4: still 2
- Queue: 15 → 16 (`greet()` unparked) → 15 (`for ((…))` parked: 1 miss, oldest)
