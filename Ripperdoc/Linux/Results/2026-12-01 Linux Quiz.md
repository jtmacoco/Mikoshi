---
title: 2026-12-01 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-12-01
track: Main
level: 3 — Merc
score: 5.5 / 9 (61%)
---

# Linux Quiz — 2026-12-01

## Summary
- Track: Main
- Level: 3 — Merc
- Score: 5.5 / 9 (61%)
- Streak at level: 0 (≥80%) · 0 (<50%)
- Level change: none

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Recall | Disk & memory | `free -h` | ❌ |
| 2 | Write it | Permissions | `sudo chown jt:devs server.log` | 🟡 |
| 3 | Fix it | Archives (review) | `tar -xzvf logs.tar.gz -C /srv/old` | 🟡 |
| 4 | Flag check | Processes | `pgrep` vs `pkill` (default SIGTERM) | 🟡 |
| 5 | Write it | Searching text (review) | `grep -l "import requests" *.py` | ✅ |
| 6 | Scenario | Jobs | `Ctrl+Z` → `bg` | ❌ |
| 7 | Recall | Users & system (review) | `id` / `uname -r` | ✅ |
| 8 | Predict the output | Environment | `$PATH` order, first match wins | ✅ |
| 9 | Write it | Archives | `gzip dump.sql` → `dump.sql.gz` | ✅ |
| 10 | ⚡ Preview (L4) | Variables | `NAME=jt` (no spaces) | ✅ |

## Missed → Review Queue
- `free -h`: answered `df -h` (disk, not RAM)
- `chown`: `user:group` was right, but no file name (same slip as `chmod` on 11-28)
- `tar -xzf … -C dir`: knew to swap `-c` for `-x`, but left out the archive name and `-C /srv/old`
- `pkill` / `kill`: said the default signal is `-9`. It's SIGTERM (15)
- `bg`: wrote `fg &`. `&` only works when you start a command

## Notes
- Streak reset to 0 (61%). Stays at Level 3
- Cleared (✅ twice): `grep -l` (missed 4 times). Already in the [[Netrunner/Quick Hacks/Linux|Linux Quick Hack]] note
- 1st ✅ since the miss: `id`, `uname`
- ⚡ Preview hits at L3: 1 (variable assignment)
- Pattern: leaving the target file off the end of commands (`chown`, `tar`, earlier `chmod`)
- Queue went 14 → 17, so 2 were parked: `export`, `sort -o`
