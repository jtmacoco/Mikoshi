---
title: 2026-12-02 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-12-02
track: Main
level: 3 — Merc
score: 6.5 / 9 (72%)
---

# Linux Quiz — 2026-12-02

## Summary
- Track: Main
- Level: 3 — Merc
- Score: 6.5 / 9 (72%)
- Streak at level: 0 (≥80%) · 0 (<50%)
- Level change: none

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Recall | Users & system | `hostname` | ❌ |
| 2 | Write it | Archives (review) | `tar -xzvf dotfiles.tar.gz -C ~/configs` | 🟡 |
| 3 | Flag check | Processes (review) | `kill` = SIGTERM, `kill -9` = SIGKILL | 🟡 |
| 4 | Predict the output | Permissions | `chmod g+w,o-r` on 644 → `-rw-rw----` = 660 | ✅ |
| 5 | Scenario | Disk & memory (review) | `free -h` | ✅ |
| 6 | Write it | Archives | `tar -czvf notes-backup.tar.gz notes/` | 🟡 |
| 7 | Scenario | Processes (review) | `pgrep spotify` | ✅ |
| 8 | Flag check | Jobs | SIGHUP on SSH drop, `nohup` | ✅ |
| 9 | Write it | Permissions (review) | `sudo chown jt:devs app.log` | ✅ |
| 10 | ⚡ Preview (L4) | Exit codes | `$?` → `2` then `0` | ✅ |

## Missed → Review Queue
- `hostname`: answered `whoami` (user name, not machine name)
- `tar -xzf … -C dir`: `-x` and `-C` right, but no archive name after `f` (`tar -xzvf -C ~/configs`)
- `kill` default signal: said SIGINT. It's SIGTERM (15); SIGINT is `Ctrl+C`. Didn't name SIGKILL for `-9`. The "why" (cleanup) was right
- `tar -czf out.tar.gz dir/`: wrote `-czvf -r notes-backup.tar.gz`. `f` grabbed `-r` as the archive name, and tar doesn't need `-r` (in tar it means append)

## Notes
- Streak reset to 0 (72%). Stays at Level 3
- Cleared (✅ twice): `pgrep` (missed 2 times). Added to the [[Netrunner/Quick Hacks/Linux|Linux Quick Hack]] note
- 1st ✅ since the miss: `free -h`, `chown`, `$?`
- ⚡ Preview hits at L3: 2
- Q8: correctly pointed out that `wget` itself catches SIGHUP (writes to `wget-log`); most programs don't
- File-name habit fixed on `chown`, still broken on `tar`: both tar misses were "`f` must be followed by the archive name"
- `tar -C` missed in 4 sessions in a row; `kill` signals in 3
- Queue went 15 → 16 (1 cleared, 2 added), so 1 was parked: `rm -i`
