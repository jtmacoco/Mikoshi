---
title: Regex Debrief
source: "[[Mikoshi/Ripperdoc/Regex/Regex|Regex]]"
tags: [ripperdoc, regex, jacked-in]
created: 2026-12-05
status: active
---

## Description

Review this before each quiz. It's built from the [[Mikoshi/Ripperdoc/Regex/Quiz#Review Queue|Review Queue]], most-missed first. Open each self-check and answer it in your head before you peek.

Built from: [[2026-12-09 Regex Quiz]], [[2026-12-08 Regex Quiz]], [[2026-12-07 Regex Quiz]], [[2026-12-06 Regex Quiz]], [[2026-12-05 Regex Quiz]]

## Notes

### Ranges include both ends
Missed: 1 (2026-12-08: Q3) · ✅ 2026-12-09

`[0-9]` is every digit, and digits start at **0**. `[1-9]` silently drops 0.

```
id[0-9]   ✅ "id0" "id7" "id9"   ❌ "idx" "id"
id[1-9]   ✅ "id7"               ❌ "id0"  ← the bug
```

> [!question]- Write a pattern for "room" plus one digit that matches "room0".
> `room[0-9]`. Not `room[1-9]`, which skips 0.

### "Anything except x" = `[^x]`
Missed: 1 (2026-12-09: Q8)

When the rule is "any character but this one", flip the set with `[^…]`. A positive list like `[a-z0-9]` leaves out spaces and punctuation, and it may still let the banned letter in.

```
b[^i]t      ✅ "bat" "b9t" "b t"   ❌ "bit" "bt"
b[a-z0-9]t  ✅ "bit"  ← lets i in   ❌ "b t"  ← misses the space
```

> [!question]- Write a pattern for "c, any one char except o, then t" that matches "c t" and "cat" but not "cot".
> `c[^o]t`

### Parked

### Cleared

- Match anywhere in the line (`a.e` hits "area"), cleared 2026-12-09
- `-i` ignores case only (`run` ≠ "Ruin"), cleared 2026-12-09
- `.` matches a space too (`a.b` hits "a b"), cleared 2026-12-09
- `.` = exactly one char (`5.5` rejects "55" and "5..5"), cleared 2026-12-08
- `.` matches digits too (`5.5` hits "505"), cleared 2026-12-08
- `\.` for a literal dot (`v.\.2` rejects "v1x2"), cleared 2026-12-07
- `.` not `*` for "any one char" (`p.n`, not `p*n`), cleared 2026-12-07

## Links

- ⬆ [[Mikoshi/Ripperdoc/Regex/Regex|Regex]]
- [[Mikoshi/Ripperdoc/Regex/Quiz|Quiz]] · [[Regex Lessons]]
