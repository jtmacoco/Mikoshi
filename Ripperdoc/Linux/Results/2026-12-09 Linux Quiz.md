---
title: 2026-12-09 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-12-09
track: Main
level: 4 — Netrunner
score: 6.5 / 9 (72%)
---

# Linux Quiz — 2026-12-09

## Summary
- Track: Main
- Level: 4 — Netrunner
- Score: 6.5 / 9 (72%)
- Streak at level: 0 (≥80%) · 0 (<50%)
- Level change: none

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Flag check | Conditionals | `-z` = empty, `-n` = not empty | ✅ |
| 2 | Write it | Loops (review) | `for file in *.md; do echo "$file $(wc -l < "$file")"; done` | 🟡 |
| 3 | Predict the output | case (review) | `banana\|lemon)` → `yellow`; `*)` → `unknown` | ✅ |
| 4 | Scenario | Processes (review) | `kill` = SIGTERM (15), `kill -9` = SIGKILL (9) | ✅ |
| 5 | Write it | while loops (review) | `while read -r host; do …; done < hosts.txt` | 🟡 |
| 6 | Write it | Disk (review) | `du -sh /var/log/* \| sort -h \| tail -n 5` | ✅ |
| 7 | Fix it | Arithmetic (review) | `-le` not `<=`; `((count++))` not `count++` | 🟡 |
| 8 | Write it | Functions (review) | `backup() { cp "$1" "$1.bak"; }; backup notes.txt` | ✅ |
| 9 | Scenario | Arguments | `for arg in "$@"; do echo "option: $arg"; done` | ❌ |
| 10 | ⚡ Preview (L5) | awk | `ps aux \| awk '{print $2}'` | 🟡 |

## Missed → Review Queue
- `for f in *.md`: loop syntax fully right (counted ✅ for the loop item), but `$(wc)` with no file hangs on stdin; needed `wc -l < "$file"`
- `while read -r`: left out `read` (`while -r hosts`); redirect after `done` was right
- `((count++))`: found `-le`, missed bare `count++` again
- `for arg in "$@"`: skipped (new)
- `awk '{print $2}'` (L5 preview): no single quotes around the program (new)

## Notes
- Up from 67% to 72%. No streak change
- **Cleared:** `kill` (✅ 12-08, ✅ 12-09) and `du -sh * | sort -h` (✅ 12-06, ✅ 12-09). Both added to the Linux Quick Hack
- 1st ✅ since the miss: file loop (syntax clean, first time with `done`), `case`, functions (`backup()` was right, a big jump from `greet(arg)`)
- `-z` / `-n` came up and was right. That item is still parked, so it doesn't count toward clearing
- Pattern: the structure is now right almost every time. Misses are a missing piece inside it (`read`, `-l`, `(( ))`, quotes)
- ⚡ Preview hits at L4: still 1
- Queue went 15 → 15 (2 cleared, 2 added). Nothing parked or unparked
