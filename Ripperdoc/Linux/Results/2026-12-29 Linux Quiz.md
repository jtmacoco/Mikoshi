---
title: 2026-12-29 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-12-29
track: Main
level: 5 — Fixer
score: 6.5 / 9 (72%)
---

# Linux Quiz — 2026-12-29

## Summary
- Track: Main
- Level: 5 — Fixer
- Score: 6.5 / 9 (72%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Write it | sed line picking (review) | `sed -i '/^;/d' qemu.conf` | 🟡 |
| 2 | Write it | find -exec (review) | `find build/ -name "*.elf" -exec size {} \;` | 🟡 |
| 3 | Write it | Guard + exit (review) | `[ $# -ne 1 ]` usage + `[ ! -f "$1" ]` check, each with `exit 1` | 🟡 |
| 4 | Predict the output | Brace expansion (review) | `cp linker.ld{,.bak}`; `mv linker.ld{.bak,}`; `src/{boot,mm}.c` | 🟡 |
| 5 | Write it | Cron (review) | `*/5 * * * *`; `30 4 * * 7` | ✅ |
| 6 | Flag check | Script safety (review) | `-e` / `-u` / `pipefail`: which one catches what | ✅ |
| 7 | Fix it | case (review) | `*)` last, missing `;;`, `exit 1` in `*)`, `esac` | ✅ |
| 8 | Scenario | Services & logs | `systemctl status` / `journalctl -u` / `systemctl restart` | ✅ |
| 9 | Write it | sed (review) | `sed -i '/^cmdline/s/quiet/debug/g' boot.conf` | 🟡 |
| 10 | ⚡ Preview (L6) | Limiting & debugging | `timeout 60 ./boot-test.sh`; `bash -x flash.sh` | 🟡 |

## Missed → Review Queue
- `sed '/^#/d'`: wrote `/;/d` with no `^`, so it deletes any line that contains `;`
- `find -exec`: left off `{} \;` (same slip as 12-28)
- Guard + `exit 1`: bare `$1` in `[ ! -f $1 ]`; no shebang (same slips as 12-28)
- `cp file{,.bak}`: left out `cp` / `mv` and the first file name when predicting the output; picked the right restore command
- `sed -i`: typed `quite` instead of `quiet`, so nothing matches; the shape was right
- `bash -x` (L6 preview): didn't know it; `timeout` was right

## Notes
- Up from 56% to 72%, the best at Level 5 so far. No streak change
- **Cleared:** `case … esac` (✅ 12-26 and today). Already in the Linux Quick Hack (Conditionals)
- 1st ✅ since the miss: cron steps, `set -euo pipefail`, `timeout`
- Strong: services and logs, cron, script safety, `case`. Weak: small pieces when writing from scratch (`{} \;`, `"$1"`, `^`, typos)
- No ❌ on the graded questions
- `awk`, `xargs`, here-docs and `<(cmd)` weren't asked: no lessons yet
- ⚡ Preview hits at L5: 0
- Queue: 15 → 14 (1 cleared) → 15 (`bash -x` added)
