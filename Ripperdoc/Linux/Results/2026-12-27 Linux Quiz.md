---
title: 2026-12-27 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-12-27
track: Main
level: 5 — Fixer
score: 5 / 9 (56%)
---

# Linux Quiz — 2026-12-27

## Summary
- Track: Main
- Level: 5 — Fixer
- Score: 5 / 9 (56%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Write it | sed (review) | `sed -i 's/nightcity/mikoshi/g' grub.cfg` | ❌ |
| 2 | Predict the output | awk | `{print $3}` → every line; `$1 == "root" {print $2}` → `120`, `75`; `END {print sum}` → `535` | ❌ |
| 3 | Write it | Brace expansion (review) | `cp linker.ld{,.old}` | ✅ |
| 4 | Fix it | find + xargs | `find build/ -name '*.o' -print0 \| xargs -0 rm` | 🟡 |
| 5 | Write it | Here-doc (review) | `cat > build.info <<EOF` with `version=$ver` inside | 🟡 |
| 6 | Flag check | Script safety | `set -euo pipefail` | ✅ |
| 7 | Scenario | Services & logs | `systemctl status` / `journalctl -u` / `systemctl start` / `systemctl enable` | ✅ |
| 8 | Write it | Process substitution | `diff <(ls iso_old/) <(ls iso_new/)` | ❌ |
| 9 | Read it | Cron | `30 2 * * *`, `*/15 * * * 1`, `crontab -e` | ✅ |
| 10 | ⚡ Preview (L6) | Parameter expansion | `${f##*/}`, `${f%.*}`, `${mode:-debug}` | ❌ |

## Missed → Review Queue
- `sed -i`: used a hint, then wrote `sed 's/nightcity/mikoshi' grub.cfg`: no closing `/`, no `g`, no `-i`
- `awk`: answered `qemu`, `120`, `75`; the program runs on every line, and `END` prints the total
- `find -print0 | xargs -0`: the pair was right, but typed `'*.0'` (zero) instead of `'*.o'`; didn't say that `xargs` splits on spaces
- Here-doc: syntax right, but wrote `set name=…` as text and hardcoded `0.3` instead of `$ver`
- `diff <(cmd1) <(cmd2)`: hint, then skipped
- `${f##*/}` / `${f%.*}` / `${var:-default}` (L6 preview): didn't know it

## Notes
- First session at Level 5: 56%, down from 89% at Level 4. No streak change
- 1st ✅ since the miss: `cp file{,.bak}`
- Nothing cleared
- Strong: services and logs, cron, `set -euo pipefail` (all clean on the first try). Weak: `sed` and `awk`
- `sed -i` now missed in 3 sessions → Quick Hacks candidate (the note has `sed 's/old/new/g'`, but not `-i`)
- ⚡ Preview hits at L5: 0
- Queue: 15 → 18 (3 added) → 15 (`"$i"`, `tar -tf`, `grep -v '^$'` parked: 1 miss, oldest)
