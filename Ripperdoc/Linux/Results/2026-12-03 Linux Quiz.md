---
title: 2026-12-03 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-12-03
track: Main
level: 3 — Merc
score: 7.5 / 9 (83%)
---

# Linux Quiz — 2026-12-03

## Summary
- Track: Main
- Level: 3 — Merc
- Score: 7.5 / 9 (83%)
- Streak at level: 1 (≥80%) · 0 (<50%)
- Level change: none (streak 1/2)

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Recall | Users & system | `uptime` | ✅ |
| 2 | Write it | Archives (review) | `tar -xzf wallpapers.tar.gz -C ~/Pictures/walls` | ✅ |
| 3 | Flag check | Processes | `ps aux` (`a` all users, `u` user format, `x` no tty) | ✅ |
| 4 | Scenario | Processes (review) | `kill` = SIGTERM (15), `kill -9` = SIGKILL | 🟡 |
| 5 | Predict the output | Environment | alias not inherited by child `bash` | ✅ |
| 6 | Write it | Permissions | `chmod 700 backup.sh` | ✅ |
| 7 | Write it | Disk & memory (review) | `du -sh * \| sort -h \| tail -3` | 🟡 |
| 8 | Scenario | Jobs | `nohup ./build.sh > build.log 2>&1 &` | ✅ |
| 9 | Recall | Users & system (review) | `hostname` | 🟡 |
| 10 | ⚡ Preview (L4) | Conditionals | `if [ -f config.yaml ]; then … else … fi` | ❌ |

## Missed → Review Queue
- `kill` / `kill -9`: commands right, but no signal number (15) and "why" was "because of the -9 flag". Didn't name SIGKILL (kernel kills it, never delivered)
- `du -sh * | sort -h`: wrote `du -ah | sort -h`. `-a` lists every file in the tree (needed `-s *`), and no `tail -3`
- `hostname`: answered `uname` / `uname -a`. Plain `uname` prints `Linux`; `-a` buries the hostname in field 2
- `if [ -f file ]` (L4 preview): wrote `fi config.yaml; echo "found"; done`, mixing in `for` loop syntax

## Notes
- Streak 1/2 at Level 3. One more session at 80% or higher moves you up
- 1st ✅ since the miss: `tar -xzf … -C` (after 4 sessions of misses)
- ⚡ Preview hits at L3: still 2
- File names on the end every time (`chmod 700 backup.sh`, the tar archive name)
- `kill` signals missed in 4 sessions in a row. The missing piece is always the "why" for SIGKILL
- Queue went 15 → 16 (`if [ -f ]` added), so 1 was parked: `--help | grep` / `man` `/word`
