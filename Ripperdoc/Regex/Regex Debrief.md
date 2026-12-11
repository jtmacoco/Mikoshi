---
title: Regex Debrief
source: "[[Mikoshi/Ripperdoc/Regex/Regex|Regex]]"
tags: [ripperdoc, regex, jacked-in]
created: 2026-12-05
status: active
---

## Description

Review this before each quiz. It's built from the [[Mikoshi/Ripperdoc/Regex/Quiz#Review Queue|Review Queue]], most-missed first. Open each self-check and answer it in your head before you peek.

Built from: [[2026-12-10 Regex Quiz]], [[2026-12-09 Regex Quiz]], [[2026-12-08 Regex Quiz]], [[2026-12-07 Regex Quiz]], [[2026-12-06 Regex Quiz]], [[2026-12-05 Regex Quiz]]

## Notes

### "Anything except x" = `[^x]`
Missed: 1 (2026-12-09: Q8) · ✅ 2026-12-10

When the rule is "any character but this one", flip the set with `[^…]`. A positive list like `[a-z0-9]` leaves out spaces and punctuation, and it may still let the banned letter in.

```
b[^i]t      ✅ "bat" "b9t" "b t"   ❌ "bit" "bt"
b[a-z0-9]t  ✅ "bit"  ← lets i in   ❌ "b t"  ← misses the space
```

> [!question]- Write a pattern for "c, any one char except o, then t" that matches "c t" and "cat" but not "cot".
> `c[^o]t`

### `\d` = one digit
Missed: 1 (2026-12-10: Q3, skipped)

`\d` is shorthand for `[0-9]`: exactly one digit. `\d\d` = two digits side by side. Plain GNU `grep -E` doesn't know `\d`, so use `[0-9]` there.

```
\d\d   ✅ "a42" "2077"   ❌ "4 2" "7"
```

> [!question]- Does `\d\d` match "x9y8"?
> No. The digits have a letter between them, and `\d\d` needs two in a row.

### `^` and `$` are line edges, not word edges
Missed: 1 (2026-12-10: Q4)

`^` = start of the **line**, `$` = end of the **line**. `^…$` = the whole line is exactly that.

```
^\w$   ✅ "a" "7" "_"   ❌ "ab" "." ""
```

> [!question]- In plain words, what does `^\d$` match?
> A line that is exactly one digit.

### `\w` has no space
Missed: 1 (2026-12-10: Q6)

`\w` = letters, digits and `_`. Nothing else: no space, no `.`, no `-`. For a space use `\s`.

```
a\wb   ✅ "a_b" "a7b"   ❌ "a b" "a.b"
```

> [!question]- Does `x\wy` match "x-y"?
> No. `-` isn't a word character.

### "Exactly" = wrap in `^…$`
Missed: 1 (2026-12-10: Q8)

Unanchored patterns match anywhere. If the rule is "exactly" or "nothing else", pin both ends.

```
^id[0-9]$   ✅ "id0"   ❌ "id42" "xid3" "id3 "
id[0-9]     ✅ "id42" "xid3"  ← too loose
```

> [!question]- Write a pattern for lines that are exactly "v" plus one digit.
> `^v[0-9]$`

### Syslog day padding
Missed: 1 (2026-12-10: Q9)

Syslog pads one-digit days: `Dec  1` (two spaces), `Dec 12` (one). Anchor the start only, since the line keeps going. Quote the pattern and name the file.

```
grep -E '^Dec  1' auth.log   ✅ "Dec  1 08:12…"   ❌ "Dec 12 22:10…"
```

> [!question]- Why not `^Dec 1`?
> One space never matches "Dec  1". Syslog puts two spaces before a single-digit day.

### `+` repeats one thing (L4 preview)
Missed: 1 (2026-12-10: Q10)

A repeat applies only to the character right before it. `ab+` = a, then 1+ b. Repeating `ab` needs `(ab)+` (L5).

```
^ab+$   ✅ "ab" "abbb"   ❌ "abab" "a"
```

> [!question]- Does `^ab+$` match "abb"?
> Yes. One a, then two b.

### Parked

### Cleared

- Ranges include both ends (`v[0-9]` hits "v0"), cleared 2026-12-10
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
