---
title: 2026-12-10 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-12-10
track: Main
level: 4 — Netrunner
score: 6.5 / 9 (72%)
---

# Linux Quiz — 2026-12-10

## Summary
- Track: Main
- Level: 4 — Netrunner
- Score: 6.5 / 9 (72%)
- Streak at level: 0 (≥80%) · 0 (<50%)
- Level change: none

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Fix it | Variables | `name="jt"` (no spaces); `${name}_files` | ✅ |
| 2 | Write it | Loops (review) | `for file in *.log; do echo "archiving: $file"; done` | ✅ |
| 3 | Predict the output | Conditionals | `[[ $f == *.txt ]]` globs → `text`; `[ "$f" == "*.txt" ]` literal → `no match` | ✅ |
| 4 | Write it | Command substitution (review) | `users=$(wc -l < /etc/passwd); echo "users: $users"` | 🟡 |
| 5 | Write it | while loops | `while true` + `((count++))` + `break` + `sleep 1` | 🟡 |
| 6 | Predict the output | Functions | `return 0` = success, so `check 20 && echo "b: big"` prints | 🟡 |
| 7 | Recall | Arguments | `$0` = script, `$2` = `eu-west`, `$#` = 3 | ✅ |
| 8 | Write it | while read (review) | `while read -r line; do echo "checking: $line"; done < servers.txt` | 🟡 |
| 9 | Write it | Conditionals + args | `[[ -d $1 ]] … else echo "not a directory: $1"; exit 1; fi` | 🟡 |
| 10 | ⚡ Preview (L5) | Brace expansion | `mkdir -p kernel/{src,include,build}` (wrote the three paths out) | ✅ |

## Missed → Review Queue
- `$(cmd)`: `$(wc -l /etc/passwd)` includes the file name; needed `< /etc/passwd`. Also left out the `users: ` label
- `while` counter loop: `((count++);` missing `)`, checked before incrementing (4 pings), no `sleep 1`. Not logged as a new item; the `(( ))` part was right
- `return 0` = success: said `check 20 && echo "b: big"` prints `1` (new)
- `while read -r`: wrote `while -r line` again, no `read`; no `checking: ` label
- `exit 1` in a script: unclosed `"`, no `$1` in the message, `return 1` instead of `exit 1` (parked item came back)

## Notes
- Same score as 12-09 (72%). No streak change
- **Cleared:** `for` loop over files (✅ 12-09, ✅ 12-10). Most-missed item ever (6 misses). Already in the Linux Quick Hack
- Strong: variables and `${}`, `[[ ]]` pattern matching, positional args
- `while read -r`: 3rd miss in 3 sessions, and the same missing `read` every time
- ⚡ Preview hits at L4: 2 of 3
- Queue: 15 → 14 (1 cleared) → 16 (`return 0` added, `$#`/`exit 1` unparked after a re-miss) → 15 (`"$i"` parked: 1 miss, oldest)
