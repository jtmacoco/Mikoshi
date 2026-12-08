---
title: Regex Debrief
source: "[[Mikoshi/Ripperdoc/Regex/Regex|Regex]]"
tags: [ripperdoc, regex, jacked-in]
created: 2026-12-05
status: active
---

## Description

Review this before each quiz. It's built from the [[Mikoshi/Ripperdoc/Regex/Quiz#Review Queue|Review Queue]], most-missed first. Open each self-check and answer it in your head before you peek.

Built from: [[2026-12-07 Regex Quiz]], [[2026-12-06 Regex Quiz]], [[2026-12-05 Regex Quiz]]

## Notes

### Match anywhere in the line
Missed: 5 (2026-12-05: Q1, Q4, Q6, Q8 · 2026-12-07: Q7)

A pattern doesn't have to fill the whole string. If it fits at **any** position, the line matches. Slide it along from left to right.

| Pattern | Matches | Why |
|---|---|---|
| `h.t` | "shot" | s**hot** |
| `cat` | "scatter" | s**cat**ter |
| `3.0` | "v3.0.1" | v**3.0**.1 |
| `a.e` | "area" | **are**a (a, r, e) |

> [!question]- Does `Log` match "blog Log"?
> Yes. The second word is "Log". One match anywhere is enough.

### `.` = exactly one character
Missed: 2 (2026-12-05: Q6 · 2026-12-06: Q4) · ✅ 2026-12-07

One slot. It can't be left empty or take two.

```
3.0   ✅ "320" "3 0" "3.0"   ❌ "30" "3..0"
5.5   ✅ "5.5" "5x5" "505"   ❌ "55" "5..5"
```

> [!question]- Does `5.5` match "5..5"?
> No. There are two characters between the 5s, and `.` takes exactly one.

### `.` matches digits too
Missed: 1 (2026-12-06: Q4) · ✅ 2026-12-07

"Any character" includes digits. In a string full of numbers, a digit can fill the dot's slot.

```
1.1   ✅ "101" "1x1" "1.1"   ❌ "11"
```

> [!question]- Does `5.5` match "505"?
> Yes. The `0` is the one character between the 5s.

### `-i` ignores case only
Missed: 1 (2026-12-06: Q7) · ✅ 2026-12-07

`-i` makes upper and lowercase equal. It doesn't skip letters, so the characters still have to sit right next to each other.

```
grep -Ei 'run'   ✅ "RUN" "Prune"   ❌ "Ruin" "r u n" "rn"
```

> [!question]- Does `grep -Ei 'run'` print "Ruin"?
> No. There's an `i` between the u and the n.

### `.` matches a space too
Missed: 1 (2026-12-07: Q1)

"Any character" means any: letters, digits, punctuation **and spaces**. A space can fill the dot's slot.

```
m.p   ✅ "map" "m p" "remap"   ❌ "mp" "maap"
```

> [!question]- Does `a.b` match "a b"?
> Yes. The space is the one character between a and b.

### Parked

### Cleared

- `\.` for a literal dot (`v.\.2` rejects "v1x2"), cleared 2026-12-07
- `.` not `*` for "any one char" (`p.n`, not `p*n`), cleared 2026-12-07

## Links

- ⬆ [[Mikoshi/Ripperdoc/Regex/Regex|Regex]]
- [[Mikoshi/Ripperdoc/Regex/Quiz|Quiz]] · [[Regex Lessons]]
