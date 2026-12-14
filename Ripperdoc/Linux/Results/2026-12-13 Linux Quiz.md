---
title: 2026-12-13 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-12-13
track: Main
level: 4 — Netrunner
score: 7 / 9 (78%)
---

# Linux Quiz — 2026-12-13

## Summary
- Track: Main
- Level: 4 — Netrunner
- Score: 7 / 9 (78%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Predict the output | Quoting | `'hi $name'` literal, `"hi $name"` expands, `hi\ \$name` escaped | ✅ |
| 2 | Write it | Command substitution (review) | `tasks=$(wc -l < todo.txt); echo "tasks left: $tasks"` | ✅ |
| 3 | Fix it | Script setup | `chmod +x hello.sh` + `./hello.sh` (or put it on `$PATH`) | ✅ |
| 4 | Write it | while read (review) | `while read -r line; do echo "up: $line"; done < servers.txt` | ✅ |
| 5 | Predict the output | Loops (ranges) | `{1..3}` → `n1 n2 n3`; `seq 0 5 15` → `0 5 10 15` | ❌ |
| 6 | Write it | `exit 1` guard (review) | `if [ "$#" -eq 0 ]; then echo "usage: deploy.sh <env>"; exit 1; fi` | 🟡 |
| 7 | Predict the output | Conditionals | `-lt` numeric → prints; `[[ 9 < 10 ]]` string compare → false | ✅ |
| 8 | Predict the output | Functions | `local x` → `in: inner`, `out: outer` | ✅ |
| 9 | Predict the output | Exit codes (review) | `return 0` → `A`, `C`; `false \|\| true && echo D` → `D` | 🟡 |
| 10 | ⚡ Preview (L5) | Brace expansion | `cp config.yml{,.bak}` | ❌ |

## Missed → Review Queue
- `seq` / `{1..3}` ranges: skipped (new)
- `exit 1` guard: logic right, but `0]` with no space and an unclosed `"`
- `a && b || c`: said `false || true && echo "D"` prints `0`, which is the exit code, not the text
- `cp file{,.bak}` (L5 preview): typed the name twice (and `.yaml` for `.yml`) (new)

## Notes
- Up from 61% to 78%, the best score at L4 so far. No streak change
- 1st ✅ since the miss: `$(cmd)` (first clean `< file` after 3 sessions of the same slip), `while read -r` (`read` and `done` both right) and `return 0` (lines A and C)
- Quoting (`'$var'` vs `"$var"`) was right, but that item is parked, so it doesn't count toward clearing
- `[[ 9 < 10 ]]`: right output, but you said `<` "doesn't work". It does work; it compares strings
- ⚡ Preview hits at L4: still 2
- Queue: 15 → 17 (2 added) → 15 (`"$i"` and `awk '{print $2}'` parked: 1 miss, oldest)
