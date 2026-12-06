---
title: Regex Debrief
source: "[[Mikoshi/Ripperdoc/Regex/Regex|Regex]]"
tags: [ripperdoc, regex, jacked-in]
created: 2026-12-05
status: active
---

## Description

Review this before each quiz. It's built from the [[Mikoshi/Ripperdoc/Regex/Quiz#Review Queue|Review Queue]], most-missed first. Open each self-check and answer it in your head before you peek.

Built from: [[2026-12-05 Regex Quiz]]

## Notes

### Match anywhere in the line
Missed: 4 (2026-12-05: Q1, Q4, Q6, Q8)

A pattern doesn't have to fill the whole string. If it fits at **any** position, the line matches. Slide it along from left to right.

| Pattern | Matches | Why |
|---|---|---|
| `h.t` | "shot" | s**hot** |
| `cat` | "scatter" | s**cat**ter |
| `3.0` | "v3.0.1" | v**3.0**.1 |

> [!question]- Does `Log` match "blog Log"?
> Yes. The second word is "Log". One match anywhere is enough.

### `\.` for a literal dot
Missed: 1 (2026-12-05: Q2)

A bare `.` means any character. To mean a real dot, escape it: `\.`.

```
v.\.2   ✅ "v1.2" "v3.2"   ❌ "v1x2" "v1-2" "v12"
```

> [!question]- Why does `v1.2` match "v1x2"?
> The unescaped `.` accepts the x. Use `v1\.2`.

### `.` = exactly one character
Missed: 1 (2026-12-05: Q6)

One slot. It can't be left empty or take two.

```
3.0   ✅ "320" "3 0" "3.0"   ❌ "30" "3..0"
```

> [!question]- Does `3.0` match "30"?
> No. Nothing sits between 3 and 0, and `.` needs exactly one character.

### `.` not `*` for "any one char"
Missed: 1 (2026-12-05: Q5)

In regex `*` means "the thing before me, zero or more times", not "anything" like in shell globs. `p*n` matches any line with an n in it.

```
p.n   ✅ "pin" "p9n" "spun"   ❌ "pn" "paan" "Pin"
```

> [!question]- Why does `p*n` match "Pin"?
> `p*` can be zero p's, so the pattern only needs an n. "Pin" has one.

### Parked

### Cleared

## Links

- ⬆ [[Mikoshi/Ripperdoc/Regex/Regex|Regex]]
- [[Mikoshi/Ripperdoc/Regex/Quiz|Quiz]] · [[Regex Lessons]]
