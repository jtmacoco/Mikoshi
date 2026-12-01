---
title: 2026-11-30 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-11-30
track: Main
level: 3 — Merc
score: 7.5 / 9 (83%)
---

# Linux Quiz — 2026-11-30

## Summary
- Track: Main
- Level: 3 — Merc
- Score: 7.5 / 9 (83%)
- Streak at level: 1 (≥80%) · 0 (<50%)
- Level change: none

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Write it | Permissions (review) | `chmod 640 secrets.env` | ✅ |
| 2 | Recall | Processes | `ps aux \| grep ssh` | ✅ |
| 3 | Scenario | Jobs (review) | `Ctrl+Z` → `jobs` → `fg` | ✅ |
| 4 | Fix it | Archives | `tar -xzf backup.tar.gz -C /tmp/restore` | ❌ |
| 5 | Scenario | Disk & memory (review) | `du -sh * \| sort -h` | ✅ |
| 6 | Scenario | Environment | `alias` in `~/.bashrc` + `source` | ✅ |
| 7 | Flag check | Processes | `nohup` and `&` | ✅ |
| 8 | Predict the output | Permissions | `chmod u+x,g-r,o=x` → `-rwx-----x` = 701 | ✅ |
| 9 | Recall | Users & system | `uname -a` / `uptime` / `id` | 🟡 |
| 10 | ⚡ Preview (L4) | Loops | `for file in *.sh; do chmod +x "$file"; echo "$file"; done` | 🟡 |

## Missed → Review Queue
- `tar -xzf … -C dir`: wrote `-czvf` (create), which would have overwritten the archive. Missed that `-f` takes the next word and that `-C` picks the destination
- `uname -a`: didn't know it
- `id`: didn't know it
- `for` loop (L4 preview): no `;` before `done`. Everything else was right

## Notes
- First ≥80% session at Level 3: streak 1/2. One more levels up to 4 — Netrunner
- 1st ✅ since the miss: `chmod` (both questions), `jobs`, `du -sh * | sort -h`. All three 11-28 slips were fixed
- Q6 counted ✅ with a correction: `export` doesn't write to `~/.bashrc` and has nothing to do with aliases
- Q9 counted 🟡 for 1 of 3 (`uptime`)
- Cleared: none
- Queue went 15 → 18, so 3 were parked: `grep -c`, `2> file`, `grep -E`
