---
title: 2026-12-30 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-12-30
track: Main
level: 5 — Fixer
score: 7 / 9 (78%)
---

# Linux Quiz — 2026-12-30

## Summary
- Track: Main
- Level: 5 — Fixer
- Score: 7 / 9 (78%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Write it | find -exec (review) | `find logs/ -name "*.log" -exec gzip {} \;` | ✅ |
| 2 | Write it | sed line picking (review) | `sed -i '/^#/d' qemu.conf` | ✅ |
| 3 | Write it | Guard + exit (review) | `[ $# -ne 1 ]` usage + `[ ! -d "$1" ]` check, each with `exit 1` | ✅ |
| 4 | Predict the output | Brace expansion (review) | `cp boot.asm{,.old}`; `mv boot.asm{.old,}`; `arch/{x86_64,arm}/boot.asm` | ✅ |
| 5 | Write it | Functions (review) | `check_file() { … return 1 … }` and the call | 🟡 |
| 6 | Write it | Cron (review) | `*/20 * * * *`; `45 18 * * 1-5` | 🟡 |
| 7 | Read it | Script safety (review) | `set -euo pipefail`: where the script stops and why | 🟡 |
| 8 | Write it | sed (review) | `sed -i '/^backup/s\|/boot\|/efi\|g' boot.cfg` | 🟡 |
| 9 | Scenario | Services & logs | `systemctl status` / `journalctl -u` / `systemctl enable --now` | ✅ |
| 10 | ⚡ Preview (L6) | Debugging & timing | `bash -x flash.sh`; `time ./build.sh` | 🟡 |

## Missed → Review Queue
- Functions: no `fi` to close the `if`, and bare `$1` in `[ ! -f $1 ]`
- Cron: `45 18 * * * 1-5` has six fields, so cron runs `1-5` as the command, every day
- `set -euo pipefail`: right stopping points, but said `rm` fails; `-u` stops on the unset variable before `rm` runs
- `sed -i`: left off the `g`, so only the first `/boot` on the line changed
- `time` (L6 preview): wrote `timer`; `bash -x` was right

## Notes
- Up from 72% to 78%, the best at Level 5 so far, but just under the 80% needed for a streak
- 1st ✅ since the miss: guard + `exit 1`, `find -exec`, `sed '/^#/d'`, `cp file{,.bak}`, `bash -x`
- Nothing cleared
- Strong: services and logs, `find -exec`, script guards. Weak: small pieces (`fi`, `g`, one `*` too many)
- No ❌ in the whole session
- `awk`, `xargs`, here-docs and `<(cmd)` weren't asked: no lessons yet
- ⚡ Preview hits at L5: 0
- Queue: 15 → 16 (`time` added) → 15 (`find -print0 | xargs -0` parked: 1 miss, oldest)
