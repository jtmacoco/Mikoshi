---
title: 2026-12-06 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-12-06
track: Main
level: 4 — Netrunner
score: 6 / 9 (67%)
---

# Linux Quiz — 2026-12-06

## Summary
- Track: Main
- Level: 4 — Netrunner
- Score: 6 / 9 (67%)
- Streak at level: 0 (≥80%) · 0 (<50%)
- Level change: none

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Fix it | Variables | `name="jt"` (no spaces around `=`) | ✅ |
| 2 | Predict the output | Quoting (review) | `'$city'` / `"$city"` / `"${city}s"` | ✅ |
| 3 | Write it | Disk & memory (review) | `du -sh ~/* \| sort -h \| tail -n 3` | ✅ |
| 4 | Write it | Loops (review) | `for f in *.log; do echo "checking $f"; done` | 🟡 |
| 5 | Recall | Command substitution | `today=$(date +%F)` | ❌ |
| 6 | Write it | Conditionals (review) | `if [ -d build ]; then …; else mkdir build; fi` | 🟡 |
| 7 | Scenario | Archives (review) | `tar -xzf kernel-src.tar.gz -C ~/src` | ✅ |
| 8 | Write it | Arguments | `if [ $# -eq 0 ]; then echo "usage…"; exit 1; fi` | 🟡 |
| 9 | Recall | Users & system (review) | `uptime` | 🟡 |
| 10 | ⚡ Preview (L5) | Brace expansion | `mkdir -p proj/{src,docs,tests}` | ✅ |

## Missed → Review Queue
- `for f in *.log`: loop structure was right, but the closing `"` was missing (`echo "checking ${file}; done`)
- `$(cmd)`: hint, then skipped. Had never used `date`
- `if [ -d build ]`: wrote `[-d build]` (no spaces inside `[ ]`) and `exec "mkdir build"` instead of `mkdir build`
- `$#` / `-z` usage check: used `-n` (backwards), no `;` before `return`, and `return` instead of `exit`
- `uptime`: added `-a`, which isn't a valid flag (carried over from `uname -a`)

## Notes
- First session at Level 4. Variables and quoting are solid
- **Cleared:** `tar -xzf … -C dir` (✅ 12-03, ✅ 12-06). It was already in the Linux Quick Hack
- 1st ✅ since the miss: `du -sh ~/*` (the `~/*` fix stuck), `'$var'` vs `"$var"`
- Pattern: script syntax details (spaces in `[ ]`, closing quotes, `;` placement) are the main source of 🟡s now. The logic is usually right
- ⚡ Preview hits at L4: 1
- Queue went 15 → 16 (1 cleared, 2 added), so `id` was parked
