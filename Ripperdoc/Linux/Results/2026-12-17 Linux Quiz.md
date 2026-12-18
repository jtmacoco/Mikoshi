---
title: 2026-12-17 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-12-17
track: Main
level: 4 — Netrunner
score: 6.5 / 9 (72%)
---

# Linux Quiz — 2026-12-17

## Summary
- Track: Main
- Level: 4 — Netrunner
- Score: 6.5 / 9 (72%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Predict the output | Exit codes (review) | `grep -q … && found \|\| missing` → `found`; `ls /nope` → `B`; `false && C \|\| true && echo D` → `D` | ✅ |
| 2 | Write it | Command substitution (review) | `nfiles=$(ls src/*.c \| wc -l); echo "C files: $nfiles"` | 🟡 |
| 3 | Write it | while read (review) | `while read -r line; do echo "loading: $line"; done < modules.txt` | ✅ |
| 4 | Write it | Guard + exit (review) | `if [[ ! -f $1 ]]; then echo "no image: $1"; exit 1; fi` | ✅ |
| 5 | Fix it | Counters (review) | `[ $n < 3 ]` → `-lt`; `n++` → `((n++))` | 🟡 |
| 6 | Predict the output | Ranges (review) | `{2..10..4}` → `2 6 10`; `seq 3 -1 1` → `3 2 1` | ✅ |
| 7 | Predict the output | Functions + `$?` | `is_root` fails → `user`; `echo "code: $?"` → `code: 0` | 🟡 |
| 8 | Recall | Arguments | `./build.sh "my kernel" fast` → `$#` = 2; `"$@"` vs `"$*"` | ❌ |
| 9 | Predict the output | Tests | `-z ""` → `empty`; `-n "jt"` → `now: jt` | ✅ |
| 10 | ⚡ Preview (L5) | find -exec | `find build -name '*.o' -exec rm {} \;` / `{} +` | ❌ |

## Missed → Review Queue
- `$(cmd)`: wrapper right, but `$(wc -l < src/)` feeds a directory to `wc`. Counting files needs `ls src/*.c | wc -l`
- `((counter++))`: spotted `<` but fixed it with `-le` (prints 4) and left bare `n++`
- `$?` (unparked): wrote `code: user`. `$?` is a number from the last command (`echo` → 0)
- `"$@"`: said `$#` = 3. Quotes keep `"my kernel"` as one arg. Didn't answer `"$@"` vs `"$*"`
- `find -exec` (L5 preview): `find build/ *.o exec rm`, no `-name`, no `-` on `-exec`, no `{} \;`; didn't know `+`

## Notes
- Down from 78% to 72%. No streak change
- **Cleared:** `while read -r line` (✅ 12-13, ✅ 12-17) and `return 0` = success (✅ 12-13, ✅ 12-17; the slip on Q7 was `$?`, not `return`). Both already in the Linux Quick Hack (`while read` row in Loops; `return 0` added to Conditionals)
- 1st ✅ since the miss: guard + `exit 1` (first fully clean one: quotes closed, spaces right), `a && b || c`, `seq` / `{}` ranges
- `find -exec` now missed in 3 sessions (all ⚡ previews)
- ⚡ Preview hits at L4: still 2
- Queue: 15 → 13 (2 cleared) → 14 (`$?` unparked after a re-miss) → 15 (`"$i"` unparked)
