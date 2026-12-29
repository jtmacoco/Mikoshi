---
title: 2026-12-28 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-12-28
track: Main
level: 5 — Fixer
score: 5 / 9 (56%)
---

# Linux Quiz — 2026-12-28

## Summary
- Track: Main
- Level: 5 — Fixer
- Score: 5 / 9 (56%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Write it | sed (review) | `sed -i 's/old/new/g' run.cfg` | ✅ |
| 2 | Predict the output | sed line picking | `/^#/d` drops the comments; `/^debug/s/true/false/` prints all four lines, one changed | 🟡 |
| 3 | Write it | find -exec (review) | `find scripts/ -name "*.sh" -exec chmod +x {} \;` | 🟡 |
| 4 | Write it | Brace expansion (review) | `mkdir -p iso/{boot,modules,logs}`; `mv kernel.cfg{.bak,}` | 🟡 |
| 5 | Scenario | Services & logs | `systemctl enable` / `systemctl start` / `journalctl -u sshd -f` | ✅ |
| 6 | Write it | Guard + exit (review) | `[ $# -ne 1 ]` usage + `[ ! -d "$1" ]` check, each with `exit 1` | 🟡 |
| 7 | Write it | Cron | `15 3 * * *`; `*/10 * * * *` | 🟡 |
| 8 | Fix it | Script safety | `set -e` → `set -euo pipefail`, and what `-u` and `pipefail` catch | ❌ |
| 9 | Write it | sed with paths | `sed -i 's\|/boot\|/efi\|g' grub.cfg`; `sed '/^#/d' grub.cfg` | 🟡 |
| 10 | ⚡ Preview (L6) | Watching & limiting | `watch -n 5 df -h`; `timeout 30 ./test.sh` | 🟡 |

## Missed → Review Queue
- `sed '/^#/d'` / `/^debug/s/…/…/`: read `d` as text that replaces `#`, and listed only the changed line; in Q9 the script was right but the file name was missing
- `find -exec`: left off `{} \;`
- `cp file{,.bak}`: wrote `cp kernel.cfg{,.bak}` to restore, which overwrites the good backup
- Guard + `exit 1`: bare `$1` in `[ ! -d $1 ]`, so a name with a space skips the guard; no shebang
- Cron: `10 * * * *` runs once an hour, not every 10 minutes
- `set -euo pipefail`: skipped; didn't know what `-u` and `pipefail` catch
- `timeout` (L6 preview): didn't know it; `watch -n 5` was right

## Notes
- Same score as last session (56%). No streak change
- 1st ✅ since the miss: `sed -i 's/old/new/g'` (after 3 misses, one day after the lesson)
- Nothing cleared
- Strong: services and logs, `sed` find and replace. Weak: endings and small pieces (`{} \;`, file name, quotes)
- `awk`, `xargs`, here-docs and `<(cmd)` weren't asked: no lessons yet
- ⚡ Preview hits at L5: 0
- Queue: 15 → 19 (4 added) → 15 (`diff <(…)`, `${f##*/}`, `> /dev/null`, `src/` vs `/src` parked: 1 miss each)
