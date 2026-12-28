---
title: 2026-12-27 Regex Quiz
source: "[[Regex Results]]"
tags: [ripperdoc, regex, completed]
created: 2026-12-27
level: 4 — Merc
score: 7.5 / 9 (83%)
---

# Regex Quiz — 2026-12-27

## Summary
- Level: 4 — Merc
- Score: 7.5 / 9 (83%)
- Streak at level: 2
- Level change: ⬆️ up to 5

## Questions
| # | Type | Topic | Pattern / Concept | Mark |
|---|---|---|---|---|
| 1 | Match it | `{n}` + `{n,m}` | `^[a-z]{3}[0-9]{1,2}$` vs "cat7", "cat42", "cat123", "ca42", "cats7", "Cat42" | ✅ |
| 2 | Write it | Exactly n (review) | `^#\d{4}-[A-Z]{2}$` | ✅ |
| 3 | Predict it | `-o` + `*` | `grep -Eo 'x[0-9]*' <<< 'x12 xx7 9x y3'` → x12, x, x7, x (said "x12, x7") | ❌ |
| 4 | Scenario | Syslog + `.*` (review) | `grep -E '^Dec +2 .*Accepted password' auth.log` → 1 line | ✅ |
| 5 | Fix it | Close every set (review) | `^[a-z_+=[0-9]+$` → `^[a-z_]+=[0-9]+$` | ✅ |
| 6 | Read it | `*` + `.*` | `^ *//.*$`, and why "// TODO" matches | ✅ |
| 7 | Scenario | `-o` | `grep -Eo '0x[0-9A-F]+' snippet.c` (left out `-o`: prints whole lines) | 🟡 |
| 8 | Write it | Escaping + `?` | `^Mk\.[0-9]+\+?$` | ✅ |
| 9 | Match it | Combo | `^[A-Z]{2,}-?[0-9]*$` vs "AB", "AB-", "AB-7", "A-7", "ABC77", "AB--7" | ✅ |
| 10 | ⚡ Preview | Groups | `^ping( ping)*$` vs "ping", "pingping", "ping ping", "ping ping ping", "ping " | ✅ |

## Missed → Review Queue
- `x[0-9]*` also matches a bare "x", because `*` allows zero digits (Q3)
- "Only the match" needs `-o`. The pattern was right, but without the flag `grep` prints whole lines (Q7)

## Notes
- Sixth L4 session. 94% → 83%: two in a row over 80%, so up to Level 5.
- Cleared: syslog lines (after 9 misses) and closing sets. Added the full syslog shape to [[Netrunner/Quick Hacks/Regex|Regex Quick Hack]].
- "Exactly n" was written correctly in Q2, so it gets its first ✅ since the last slip.
- `*` and `-o` both cleared on 2026-12-22 and are back in the queue. `*` was right in Q6 and Q9; it slipped only when combined with `-o`.
- Sixth ⚡ preview hit at L4 (6/6).
