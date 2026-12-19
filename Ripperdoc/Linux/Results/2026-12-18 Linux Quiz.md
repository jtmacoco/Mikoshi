---
title: 2026-12-18 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-12-18
track: Main
level: 4 — Netrunner
score: 5.5 / 9 (61%)
---

# Linux Quiz — 2026-12-18

## Summary
- Track: Main
- Level: 4 — Netrunner
- Score: 5.5 / 9 (61%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Write it | Command substitution (review) | `entries=$(wc -l < /var/log/pacman.log); echo "pacman log: $entries entries"` | ✅ |
| 2 | Predict the output | Exit codes (review) | `mkdir … && A \|\| B` → `A`; again → `D`; `false \|\| false && E \|\| F` → `F` | 🟡 |
| 3 | Write it | Guard + exit (review) | `[ $# -ne 1 ]` usage + `[[ ! -b $1 ]]` guard, each with `exit 1` | ❌ |
| 4 | Recall | Arguments (review) | `"release v2" kernel "x86 64"` → `$#` = 3, `$3` = `x86 64`, `"$@"` loop = 3 lines | 🟡 |
| 5 | Predict the output | case | `boot.asm` → `assembly`; `makefile` → `unknown` (case-sensitive) | ✅ |
| 6 | Write it | Loops over files | `for file in *.c; do echo "compiling: $file"; done` | 🟡 |
| 7 | Predict the output | Functions + `$?` (review) | `local count` → `inside: 6`, `status: 3`, `outside: 10` | ✅ |
| 8 | Fix it | Counters (review) | `tries=1`, `[[ $tries -le 3 ]]`, `((tries++))` | ✅ |
| 9 | Predict the output | Quoting | `dir="my kernel"`: `ls -d $dir` splits into 2 args → errors; `"$dir"` works | ❌ |
| 10 | ⚡ Preview (L5) | find -exec | `find build/ -name '*.o' -exec rm {} \;` / `{} +` | ❌ |

## Missed → Review Queue
- `a && b || c`: said `false || false && echo E || echo F` prints `E`. The second `false` leaves status 1, so `&&` skips and `||` prints `F`
- Guard + `exit 1`: skipped
- `"$@"` / `$#`: gave the meaning of `$#`, not its value (3); said the `"$@"` loop prints 4 lines (it's 3)
- `for f in *.c` (cleared 2026-12-10, back in): loop right, but a stray `'` in `*.c'` leaves the quote open
- Unquoted `$var` word splitting (new): said `ls -d $dir` lists `my kernel`
- `find -exec` (L5 preview): `find build/ *.o -exec rm;`, no `-name`, no `{} \;`; said `rm -r` for batching

## Notes
- Down from 72% to 61%. No streak change
- 1st ✅ since the miss: `$(cmd)` (clean `< file`), `$?` (`status: 3`) and `((counter++))` (all three fixes)
- Guard and `a && b || c` were both one ✅ from clearing and slipped back
- Quoting is the theme: an unclosed quote (Q6), `"$@"` keeping args whole (Q4), and `$dir` splitting (Q9)
- `find -exec` now missed in 4 sessions
- ⚡ Preview hits at L4: still 2
- Queue: 15 → 17 (`for f in *.c` back, unquoted `$var` added) → 15 (`"$i"` and `greet()` parked: 1 miss, oldest)
