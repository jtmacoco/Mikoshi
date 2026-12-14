---
title: Regex Debrief
source: "[[Mikoshi/Ripperdoc/Regex/Regex|Regex]]"
tags: [ripperdoc, regex, jacked-in]
created: 2026-12-05
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Regex/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-13 Regex Quiz]]

## Focus

1. Syslog day padding ❌ ❌ 🟡
2. `+` repeats one thing 🟡 ❌ ❌
3. `^` and `$` are line edges, not word edges ❌ 🟡 ✅ (one ✅ from clearing)

## Notes

### Syslog day padding
❌ ❌ 🟡 · last slip: right pattern, but no file named

```
grep -E '^Dec 12' auth.log    ✅ "Dec 12 22:10…"   ❌ "Dec  1 08:12…"
grep -E '^Dec  2' auth.log    ✅ "Dec  2 03:14…"   ❌ "Dec 12 22:10…"
```
- Syslog pads one-digit days: `Dec  2` (two spaces), `Dec 12` (one). `^Dec 1` also hits "Dec 12".
- Anchor the start only, because the line keeps going. Quote the pattern and **name the file**, or grep sits waiting for input.

> [!question]- Self-check: why does `^Dec  2$` find nothing?
> `$` requires the line to end right after "2", but a timestamp and message follow it.

### `+` repeats one thing
🟡 ❌ ❌ · last slip: picked "xyy" for `^x+y$` and missed "xxxy" · ⚡ preview

```
^x+y$    ✅ "xy" "xxxy"    ❌ "xyy" "xyxy" "y"
^go+d$   ✅ "god" "good"   ❌ "gd" "gogod"
```
- `+` applies only to the character **right before** it. Point at that character first, then read the rest literally.
- `+` needs at least one. Repeating a chunk needs `(go)+` (L5).

> [!question]- Self-check: which match `^ab+$`: "ab", "abbb", "aab", "abab"?
> "ab" and "abbb". Only the `b` repeats, and the line must start with one `a`.

### `^` and `$` are line edges, not word edges
❌ 🟡 ✅ · last slip: read `^\d$` as "starts and ends with a digit"

```
^\d\d$   ✅ "42" "07"   ❌ "421" "4 2" "x42"
```
- `^` = start of the **line**, `$` = end of the **line**. Together, `^…$` means the whole line is exactly what's between them.

> [!question]- Self-check: does `^\d$` match "7a"?
> No. The line must be one digit and nothing else.

### "Exactly" = wrap in `^…$`
❌ ❌ ✅ · last slip: wrote `v\d`, which hits "v12" and "xv3"

```
^port[0-9]$   ✅ "port1"   ❌ "port12" "myport3" "port3 "
port[0-9]     ✅ "port12" "myport3"  ← too loose
```
- Unanchored patterns match anywhere. If the rule says "exactly" or "nothing else", pin both ends.

> [!question]- Self-check: write a pattern for lines that are exactly "k" plus one digit.
> `^k[0-9]$`. It matches "k5" but not "k55".

### `\w` has no space or punctuation
🟡 ✅ 🟡 · last slip: said `\w\w\w` matches "--x--"

```
\w\w\w   ✅ "a_1" "Hey!"   ❌ "--x--" "ab c"
```
- `\w` = letters, digits and `_`. No space, `.`, `-` or `!`.
- `\w\w\w` needs three of them **in a row**.

> [!question]- Self-check: does `k\wz` match "k.z"? "k_z"?
> "k_z" only. `.` isn't a word character.

### `\S` = anything except whitespace
❌ · last slip: said `a\Sb` matches "a b"

```
a\Sb   ✅ "a-b" "a_b"   ❌ "a b" "ab" "a  b"
```
- A capital shortcut is the opposite: `\S` = not whitespace, `\W` = not a word char, `\D` = not a digit.

> [!info]- New to this?
> `\s` matches one space or tab. Capitalizing it flips the meaning, so `\S` matches one character of any kind **except** a space or tab. It still uses up exactly one character, so "ab" (nothing between) fails.

> [!question]- Self-check: does `x\Wy` match "x-y"? "x_y"?
> "x-y" only. `_` counts as a word char, so `\W` rejects it.

### `\d` = one digit
❌ ✅ · last slip: skipped

```
\d\d   ✅ "a42" "2077"   ❌ "4 2" "7"
```
- `\d` = `[0-9]`, exactly one digit. `\d\d` = two in a row.
- Plain GNU `grep -E` doesn't know `\d`, so use `[0-9]` there.

> [!question]- Self-check: does `\d\d` match "x9y8"?
> No. A letter sits between the digits.

## Parked

_Empty._

## Cleared

- "Anything except x" = `[^x]` (`c[^o]t` hits "c t", not "cot") · cleared 2026-12-13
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
