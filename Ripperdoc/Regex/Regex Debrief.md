---
title: Regex Debrief
source: "[[Mikoshi/Ripperdoc/Regex/Regex|Regex]]"
tags: [ripperdoc, regex, jacked-in]
created: 2026-12-05
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Regex/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-12 Regex Quiz]]

## Focus

1. `^` and `$` are line edges, not word edges ❌ 🟡
2. "Exactly" = wrap in `^…$` ❌ ❌
3. "Anything except x" = `[^x]` ❌ ✅ (one ✅ from clearing)

## Notes

### `^` and `$` are line edges, not word edges
❌ 🟡 · last slip: read `^\d$` as "starts and ends with a digit"

```
^\d$      ✅ "7"            ❌ "123" "7a"   ← one digit, nothing else
^\d.*\d$  ✅ "123" "7a7"    ← "starts and ends with a digit" (L4)
```
- `^` = start of the **line**, `$` = end of the **line**. Together, `^…$` means the whole line is exactly what's between them.

> [!question]- Self-check: does `^\d\d$` match "7"? "42"? "421"?
> Only "42". The line must be exactly two digits.

### "Exactly" = wrap in `^…$`
❌ ❌ · last slip: wrote `v\d`, which hits "v12" and "xv3"

```
^v[0-9]$   ✅ "v0" "v9"    ❌ "v12" "xv3" "v3 "
v[0-9]     ✅ "v12" "xv3"  ← too loose
```
- Unanchored patterns match anywhere. If the rule says "exactly" or "nothing else", pin both ends.

> [!question]- Self-check: write a pattern for lines that are exactly "k" plus one digit.
> `^k[0-9]$`. It matches "k5" but not "k55".

### Syslog day padding
❌ ❌ · last slip: `^December\s2$`, unquoted, with no file name

```
grep -E '^Dec  2' auth.log    ✅ "Dec  2 03:14…"   ❌ "Dec 12 22:10…"
```
- Syslog writes `Dec`, not `December`, and pads one-digit days: `Dec  2` (two spaces), `Dec 12` (one).
- Anchor the start only, because the line keeps going. Quote the pattern and name the file.

> [!question]- Self-check: why does `^Dec  2$` find nothing?
> `$` requires the line to end right after "2", but a timestamp and message follow it.

### `+` repeats one thing
🟡 ❌ · last slip: picked "god", "gd" and "gogod" for `^go+d$` · ⚡ preview

```
^go+d$   ✅ "god" "good"   ❌ "gd" "gogod"
```
- A repeat applies only to the character right before it. `go+d` = g, then 1+ o, then d.
- `+` needs at least one. Repeating `go` needs `(go)+` (L5).

> [!question]- Self-check: which match `^bo+t$`: "bt", "bot", "boot", "bobot"?
> "bot" and "boot". "bt" has no o, and "bobot" would need `(bo)+t`.

### "Anything except x" = `[^x]`
❌ ✅ · last slip: wrote `b[a-z0-9]t`

```
b[^i]t      ✅ "bat" "b9t" "b t"   ❌ "bit" "bt"
b[a-z0-9]t  ✅ "bit"  ← lets i in   ❌ "b t"  ← misses the space
```
- A positive list leaves out spaces and punctuation, and may still let the banned letter in. Flip the set with `[^…]`.

> [!question]- Self-check: "c, any one char except o, then t". It should match "c t" and "cat" but not "cot".
> `c[^o]t`

### `\d` = one digit
❌ ✅ · last slip: skipped

```
\d\d   ✅ "a42" "2077"   ❌ "4 2" "7"
```
- `\d` = `[0-9]`, exactly one digit. `\d\d` = two in a row.
- Plain GNU `grep -E` doesn't know `\d`, so use `[0-9]` there.

> [!question]- Self-check: does `\d\d` match "x9y8"?
> No. A letter sits between the digits.

### `\w` has no space
🟡 ✅ · last slip: said `a\wb` matches "a b"

```
a\wb   ✅ "a_b" "a7b"   ❌ "a b" "a.b"
```
- `\w` = letters, digits and `_`. No space, `.` or `-`. For a space, use `\s`.

> [!question]- Self-check: does `k\wz` match "k.z"?
> No. `.` isn't a word character.

## Parked

_Empty._

## Cleared

- Ranges include both ends (`v[0-9]` hits "v0") · cleared 2026-12-10
- Match anywhere in the line (`a.e` hits "area") · cleared 2026-12-09
- `-i` ignores case only (`run` ≠ "Ruin") · cleared 2026-12-09
- `.` matches a space too (`a.b` hits "a b") · cleared 2026-12-09
- `.` = exactly one char (`5.5` rejects "55" and "5..5") · cleared 2026-12-08
- `.` matches digits too (`5.5` hits "505") · cleared 2026-12-08
- `\.` for a literal dot (`v.\.2` rejects "v1x2") · cleared 2026-12-07
- `.` not `*` for "any one char" (`p.n`, not `p*n`) · cleared 2026-12-07

## Links

- ⬆ [[Mikoshi/Ripperdoc/Regex/Regex|Regex]]
- [[Mikoshi/Ripperdoc/Regex/Quiz|Quiz]]: the live Review Queue · [[Regex Lessons]]
