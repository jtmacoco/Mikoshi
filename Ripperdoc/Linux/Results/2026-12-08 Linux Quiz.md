---
title: 2026-12-08 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-12-08
track: Main
level: 4 — Netrunner
score: 6 / 9 (67%)
---

# Linux Quiz — 2026-12-08

## Summary
- Track: Main
- Level: 4 — Netrunner
- Score: 6 / 9 (67%)
- Streak at level: 0 (≥80%) · 0 (<50%)
- Level change: none (the <50% streak reset, so no drop to Level 3)

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Recall | Script setup | `#!/usr/bin/env bash` + `chmod +x` | ✅ |
| 2 | Write it | Loops (review) | `for file in *.txt; do echo "found: $file"; done` | 🟡 |
| 3 | Write it | Conditionals (review) | `if [ -f ~/.bashrc ]; then …; else …; fi` | ✅ |
| 4 | Predict the output | Exit codes (review) | `true && echo one \|\| echo two` → `one` / `three` / `five` | ✅ |
| 5 | Write it | Command substitution (review) | `kver=$(uname -r); echo "Running kernel $kver"` | ✅ |
| 6 | Scenario | Processes (review) | `kill` = SIGTERM (15), `kill -9` = SIGKILL (9) | ✅ |
| 7 | Write it | while loops | `while true` counter + `break`, `((counter++))` | 🟡 |
| 8 | Write it | Functions | `greet() { echo "Hello, $1"; }; greet jt` | ❌ |
| 9 | Write it | Loops (C-style) | `for ((i=0; i<5; i++)); do echo "$i"; done` | ❌ |
| 10 | ⚡ Preview (L5) | find -exec | `find . -name '*.o' -exec rm {} \;` | ❌ |

## Missed → Review Queue
- `for f in *.txt`: everything right except closing with `end` instead of `done`
- `((counter++))`: wrote bare `counter++` (runs as a command, so it loops forever); used `==` instead of `-eq`
- `greet() { … $1 }`: wrote `greet(arg) echo …`. Bash functions take no named params and need `{ }` (new)
- `for ((i=0; i<5; i++))`: wrote Python's `range(0..4)` (new)
- `find -exec` (L5 preview): no `-name`, no `{} \;`

## Notes
- Up from 39% to 67%. The <50% streak reset
- 1st ✅ since the miss: `kill` (full answer with numbers), `&&`/`||` (gave the printed text this time), `$(cmd)`, `if [ -f ]`
- Loop over files: 6th miss, but this one was only the closing word. Glob, `$`, quotes and `;` are all fixed
- New weak spot: syntax from other languages (`end`, `range()`, `greet(arg)`, `counter++`). Bash arithmetic needs `(( ))`
- Queue went 15 → 18 (3 added, none cleared), so 3 were parked: `tar -czf`, `'$var'` vs `"$var"`, `[ $# -eq 0 ]`
