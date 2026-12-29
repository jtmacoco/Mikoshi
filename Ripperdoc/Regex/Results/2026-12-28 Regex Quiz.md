---
title: 2026-12-28 Regex Quiz
source: "[[Regex Results]]"
tags: [ripperdoc, regex, completed]
created: 2026-12-28
level: 5 — Solo
score: 6.5 / 9 (72%)
---

# Regex Quiz — 2026-12-28

## Summary
- Level: 5 — Solo
- Score: 6.5 / 9 (72%)
- Streak at level: 0
- Level change: none

## Questions
| # | Type | Topic | Pattern / Concept | Mark |
|---|---|---|---|---|
| 1 | Match it | Groups | `^ba(na)+$` vs "ba", "bana", "banana", "banaa", "banan", "bananana" | ✅ |
| 2 | Write it | OR | `^(warn\|error)$` | ✅ |
| 3 | Predict it | `-o` + `*` (review) | `grep -Eo 'v[0-9]*' <<< 'v2 dev v10 vv3'` → v2, v, v10, v, v3 | ✅ |
| 4 | Match it | Word boundaries | `\bram\b` vs "ram", "ram_used", "free ram: 8", "program", "ram-slot", "ram2" | ✅ |
| 5 | Scenario | OR + `-o` (review) | `grep -Eo '(GET\|POST) [^ ]+' access.log` (wrote `'"(POST\|GET) .+"$'`, no file: grabs the rest of the line) | 🟡 |
| 6 | Write it | Groups + `{n}` (review) | `^\d{2}(:\d{2}){2}$` | ✅ |
| 7 | Fix it | Greedy | `user=.*;` → `user=[^;]*;` (skipped) | ❌ |
| 8 | Read it | OR + anchors | `^sudo\|root$` = starts with sudo OR ends with root (said "anything with sudo or root") | 🟡 |
| 9 | Predict it | Greedy vs lazy | `\[.*\]` with `-Eo` vs `\[.*?\]` with `-Po` on "[ok] ping [fail] scan" (lazy: left out "[fail]") | 🟡 |
| 10 | ⚡ Preview | Backreferences | `([a-z])\1` vs "book", "later", "hello", "abab", "noon", "radar" (said "abab") | ❌ |

## Missed → Review Queue
- Greedy `.*` / `.+` runs to the last stop character. `[^;]*` stops at the first one (Q5, Q7)
- `^a|b$` splits the anchors too: starts with a OR ends with b (Q8)
- Lazy `.*?` shortens each match, but `-o` still prints every match on the line (Q9)
- ⚡ `([a-z])\1` is a doubled letter, not a repeated chunk (Q10)

## Notes
- First L5 session. Groups, plain OR and `\b` were right first try; greedy vs lazy is the gap.
- Cleared: "exactly n" is `{n}`. Added to [[Netrunner/Quick Hacks/Regex|Regex Quick Hack]].
- `*` allowing zero was right in Q3, and `-o` was used correctly in Q5, so each gets its first ✅ since the last slip.
- Asked mid-quiz what `-P` does and what lazy means.
