---
title: Regex Debrief
source: "[[Mikoshi/Ripperdoc/Regex/Regex|Regex]]"
tags: [ripperdoc, regex, jacked-in]
created: 2026-12-05
status: active
---

## Description

Review this before each quiz. It's built from the [[Mikoshi/Ripperdoc/Regex/Quiz#Review Queue|Review Queue]], most-missed first. Open each self-check and answer it in your head before you peek.

Built from: [[2026-12-08 Regex Quiz]], [[2026-12-07 Regex Quiz]], [[2026-12-06 Regex Quiz]], [[2026-12-05 Regex Quiz]]

## Notes

### Match anywhere in the line
Missed: 5 (2026-12-05: Q1, Q4, Q6, Q8 · 2026-12-07: Q7) · ✅ 2026-12-08

A pattern doesn't have to fill the whole string. If it fits at **any** position, the line matches. Slide it along from left to right.

| Pattern | Matches | Why |
|---|---|---|
| `h.t` | "shot" | s**hot** |
| `cat` | "scatter" | s**cat**ter |
| `3.0` | "v3.0.1" | v**3.0**.1 |
| `a.e` | "area" | **are**a (a, r, e) |

> [!question]- Does `Log` match "blog Log"?
> Yes. The second word is "Log". One match anywhere is enough.

### `-i` ignores case only
Missed: 1 (2026-12-06: Q7) · ✅ 2026-12-07

`-i` makes upper and lowercase equal. It doesn't skip letters, so the characters still have to sit right next to each other.

```
grep -Ei 'run'   ✅ "RUN" "Prune"   ❌ "Ruin" "r u n" "rn"
```

> [!question]- Does `grep -Ei 'run'` print "Ruin"?
> No. There's an `i` between the u and the n.

### `.` matches a space too
Missed: 1 (2026-12-07: Q1) · ✅ 2026-12-08

"Any character" means any: letters, digits, punctuation **and spaces**. A space can fill the dot's slot.

```
m.p   ✅ "map" "m p" "remap"   ❌ "mp" "maap"
```

> [!question]- Does `a.b` match "a b"?
> Yes. The space is the one character between a and b.

### Ranges include both ends
Missed: 1 (2026-12-08: Q3)

`[0-9]` is every digit, and digits start at **0**. `[1-9]` silently drops 0.

```
id[0-9]   ✅ "id0" "id7" "id9"   ❌ "idx" "id"
id[1-9]   ✅ "id7"               ❌ "id0"  ← the bug
```

> [!question]- Write a pattern for "room" plus one digit that matches "room0".
> `room[0-9]`. Not `room[1-9]`, which skips 0.

### Parked

### Cleared

- `.` = exactly one char (`5.5` rejects "55" and "5..5"), cleared 2026-12-08
- `.` matches digits too (`5.5` hits "505"), cleared 2026-12-08
- `\.` for a literal dot (`v.\.2` rejects "v1x2"), cleared 2026-12-07
- `.` not `*` for "any one char" (`p.n`, not `p*n`), cleared 2026-12-07

## Links

- ⬆ [[Mikoshi/Ripperdoc/Regex/Regex|Regex]]
- [[Mikoshi/Ripperdoc/Regex/Quiz|Quiz]] · [[Regex Lessons]]
