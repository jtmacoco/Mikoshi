---
title: 2026-11-28 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-11-28
track: Main
level: 3 — Merc
score: 6 / 9 (67%)
---

# Linux Quiz — 2026-11-28

## Summary
- Track: Main
- Level: 3 — Merc
- Score: 6 / 9 (67%)
- Streak at level: 0 (≥80%) · 0 (<50%)
- Level change: none

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Write it | Permissions (review) | `chmod 754 deploy.sh` | 🟡 |
| 2 | Flag check | Archives | `tar -tf loot.tar.gz` | ❌ |
| 3 | Scenario | Jobs (review) | `Ctrl+Z` → `jobs` → `fg %1` | 🟡 |
| 4 | Scenario | Environment | `source ~/.bashrc` | ✅ |
| 5 | Write it | Searching text (review) | `grep -l mutex *.h` | ✅ |
| 6 | Scenario | Processes (review) | `kill` vs `kill -9` | ✅ |
| 7 | Fix it | Environment (review) | `export TARGET=x86_64` | ✅ |
| 8 | Scenario | Disk & memory (review) | `du -sh * \| sort -h` | 🟡 |
| 9 | Predict the output | Permissions (review) | `chmod u+x,g+w,o-r` → `-rwxrw----` = 760 | 🟡 |
| 10 | ⚡ Preview (L4) | Loops | `for file in *.log; do wc -l "$file"; done` | 🟡 |

## Missed → Review Queue
- `chmod`: Q1 left out the file name (digits were right). Q9 wrote 750 for `rwxrw----`, but group `rw-` is 6
- `tar -tf`: didn't know `-t` (list), and read `-f` as "all the files" instead of "file name comes next"
- `jobs`: remembered it this time, but added a `-c` flag that doesn't exist
- `du -sh * | sort -h`: left out `*`, and used `sort -rn` (ignores K/M/G, biggest on top)
- `for` loop (L4 preview): no `;` before `done`, and `$file` wasn't quoted

## Notes
- 1st ✅ since the miss: `grep -l`, `export`, `kill` vs `kill -9`
- `for` loop is closer: the glob and `$` are fixed since 11-27
- Cleared: none
- Queue went 15 → 16 with `tar -tf`, so 1 was parked: `grep -rn`
