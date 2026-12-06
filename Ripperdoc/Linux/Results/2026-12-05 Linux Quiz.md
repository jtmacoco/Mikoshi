---
title: 2026-12-05 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-12-05
track: Main
level: 3 — Merc
score: 7.5 / 9 (83%)
---

# Linux Quiz — 2026-12-05

## Summary
- Track: Main
- Level: 3 — Merc
- Score: 7.5 / 9 (83%)
- Streak at level: 2 (≥80%) · 0 (<50%)
- Level change: ⬆️ up to 4 — Netrunner

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Recall | Environment | `source ~/.bashrc` | ✅ |
| 2 | Scenario | Processes (review) | `kill` = SIGTERM (15), `kill -9` = SIGKILL (9) | ✅ |
| 3 | Predict the output | Processes | `ps aux \| grep firefox` matches the grep itself | ✅ |
| 4 | Write it | Disk & memory (review) | `du -sh ~/* \| sort -h \| tail -n 5` | 🟡 |
| 5 | Fix it | Environment | `PATH="$PATH:$HOME/bin"` (no spaces around `=`) | ✅ |
| 6 | Write it | Archives (review) | `tar -czf projects-2026-12-05.tar.gz projects` | ✅ |
| 7 | Predict the output | Permissions | dir `r-x` for group: `cd` ✅, `ls` ✅, `touch` ❌ | ✅ |
| 8 | Recall | Jobs | `fg %2` / plain `fg` | ✅ |
| 9 | Recall | Users & system | `uptime` | ❌ |
| 10 | ⚡ Preview (L4) | Quoting | `echo '$name' "$name" $name` → `$name jt jt` | ❌ |

## Missed → Review Queue
- `du -sh * | sort -h`: wrote `du -sh ~`, which is one total for the whole folder. Needed `~/*`
- `uptime`: answered `uname -a` (kernel info, not uptime or load)
- `'single'` vs `"double"` quotes (L4 preview): said all three print `jt`. Single quotes don't expand `$name`

## Notes
- ⬆️ Two sessions in a row at 80% or higher. Promoted to Level 4 — Netrunner (loops & scripting)
- Q1 and Q8 were regraded to ✅. Q1's missing space was lost in the message; Q8's `&2` was a typo for `%2`
- 1st ✅ since the miss: `kill` signals (full answer with the why, after 4 sessions of misses), `tar -czf`
- Mixing up `uname` / `uptime` / `hostname` keeps happening: the `u` commands blur together
- Queue went 15 → 17 (2 added, none cleared), so 2 were parked: `grep -v '^$'`, `tar -tf`
