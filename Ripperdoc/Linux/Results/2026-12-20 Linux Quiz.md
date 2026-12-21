---
title: 2026-12-20 Linux Quiz
source: "[[Linux Results]]"
tags: [ripperdoc, linux, completed]
created: 2026-12-20
track: Main
level: 4 — Netrunner
score: 5.5 / 9 (61%)
---

# Linux Quiz — 2026-12-20

## Summary
- Track: Main
- Level: 4 — Netrunner
- Score: 5.5 / 9 (61%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Topic | Command / Concept | Mark |
|---|---|---|---|---|
| 1 | Write it | Loops over files (review) | `for file in include/*.h; do echo "header: $file"; done` | 🟡 |
| 2 | Predict the output | Variables | `"$name_v2"` → empty (unset var); `"${name}_v2"` → `kernel_v2` | 🟡 |
| 3 | Write it | Command substitution (review) | `nasm=$(find arch/x86_64 -type f -name '*.asm' \| wc -l)` | ✅ |
| 4 | Write it | while loops | `while true; do if grep -q PANIC serial.log; then …; break; fi; sleep 1; done` | ❌ |
| 5 | Predict the output | Exit codes (review) | `true && A \|\| B` → `A`; `false && C \|\| D` → `D`; `ls /nope \|\| E && F` → `E`, `F` | 🟡 |
| 6 | Recall | Script setup | `#!/usr/bin/env bash` finds bash on `$PATH`; `$0` = script name | ✅ |
| 7 | Fix it | `[ ]` vs `[[ ]]` | empty `$arch` vanishes: quote `"$arch"` or use `[[ ]]` | ✅ |
| 8 | Write it | case | `case "$1" in build\|b) …;; clean) …;; *) …;; esac` | ❌ |
| 9 | Predict the output | Functions | `local n`, `return 0/1` → `big`, `small`, `n is 2` | ✅ |
| 10 | ⚡ Preview (L5) | Here-docs | `cat > grub.cfg <<EOF … EOF` | ❌ |

## Missed → Review Queue
- `for f in *.c`: loop and quotes right, but `include/$file` doubles the path (the glob already has it)
- `${var}` braces (new): said `"$name_v2"` prints literally; it's an unset variable, so empty
- `while true` + `break` (new): `while 1`, `if [ grep … ]`, no `break`, no `fi`
- `a && b || c`: missed `E` on line 3; `||` runs `echo E`, then `&&` runs `echo F`
- `case … esac` (cleared 2026-12-12, back in): skipped
- Here-doc `<<EOF` (L5 preview, new): skipped

## Notes
- Same as last time, 61%. No streak change
- **Cleared:** `$(cmd)` (✅ 12-18, ✅ 12-20). Count-files row added to the Linux Quick Hack (Command Substitution)
- 1st ✅ since the miss: `"$var"` vs bare `$var` (Q7, quote or `[[ ]]`)
- Strong: script setup, functions, `[ ]` quoting. Weak: writing control flow from scratch (`while`, `case`)
- `for f in *.c` and `a && b || c` both slipped again on small details, not the idea
- ⚡ Preview hits at L4: still 2
- Queue: 15 → 14 (1 cleared) → 18 (4 added) → 15 (`sed -i`, `for ((…))`, `cp file{,.bak}` parked: 1 miss, oldest)
