---
title: 2026-12-30 Regex Quiz
source: "[[Regex Results]]"
tags: [ripperdoc, regex, completed]
created: 2026-12-30
level: 5 — Solo
score: 5 / 9 (56%)
---

# Regex Quiz — 2026-12-30

## Summary
- Level: 5 — Solo
- Score: 5 / 9 (56%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Topic | Pattern / Concept | Mark |
|---|---|---|---|---|
| 1 | Match it | OR + `?` | `^(up\|down)[0-9]?$` vs "up", "down3", "updown", "up12", "down", "sup1" (also picked "up12") | 🟡 |
| 2 | Write it | Word boundaries (review) | `\bport\b` | ✅ |
| 3 | Predict it | Greedy (review) | `grep -Eo 'id=.*,' <<< 'id=7, id=42, ok'` → id=7, id=42, on one line (said "id=7," "id=42," "ok") | ❌ |
| 4 | Scenario | Groups + OR | `grep -E 'Accepted (publickey\|password) for (v\|judy) from' auth.log` → 2 lines | ✅ |
| 5 | Fix it | OR + anchors (review) | `^GET\|POST$` → `^(GET\|POST)$` | ✅ |
| 6 | Predict it | Group + `+` + `-o` | `grep -Eo '(ab)+' <<< 'ab abab aab abb'` → ab, abab, ab, ab (said "ababab", "abab") | ❌ |
| 7 | Write it | Groups | `^(Mon\|Monday)$` (shorter: `^Mon(day)?$`) | ✅ |
| 8 | Predict it | Lazy (review) | `grep -Po '".*?"' <<< 'say "hi" then "bye" end'` → "hi", "bye" (left off the quotes) | 🟡 |
| 9 | Match it | Group + `*` (review) | `^ls( -[a-z])*$` vs "ls", "ls -l", "ls -l -a", "ls-l", "ls -", "ls -la" (missed "ls", picked "ls -la") | ❌ |
| 10 | ⚡ Preview | Backreferences | `([a-z])\1` vs "book", "later", "abab", "hello", "xyx" | ✅ |

## Missed → Review Queue
- `?` allows at most one, so `[0-9]?$` can't get past "up12" (Q1)
- Greedy `.*` runs to the last comma, giving one long match (Q3)
- `(ab)+` copies must touch. A space ends the match, and `-o` prints each match separately (Q6)
- `-o` prints everything matched, including the quotes in the pattern (Q8)
- `*` on a group allows zero copies, so "ls" matches; `[a-z]` is one letter, so "ls -la" doesn't (Q9)

## Notes
- Third L5 session. 78% → 56%.
- Every pattern I wrote or fixed was right (Q2, Q4, Q5, Q7). All the lost points came from reading patterns: Match it and Predict it.
- Cleared: `^a|b$` splits the anchors. Added to [[Netrunner/Quick Hacks/Regex|Regex Quick Hack]].
- First ⚡ preview hit at L5: "abab" was left out this time.
- `*` allowing zero is now at 4 misses, the last two both on a repeated group.
