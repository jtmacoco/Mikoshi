---
title: Regex Debrief
source: "[[Mikoshi/Ripperdoc/Regex/Regex|Regex]]"
tags: [ripperdoc, regex, jacked-in]
created: 2026-12-05
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Regex/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-18 Regex Quiz]]

## Focus

1. Syslog day padding ❌ ❌ 🟡 ❌
2. `+` repeats one thing 🟡 ❌ ❌ ✅
3. `\w` has no space or punctuation 🟡 ✅ 🟡 ✅ (one ✅ from clearing)

## Notes

### Syslog day padding
❌ ❌ 🟡 ❌ · last slip: one space in `Dec 1`, so 0 lines

```
grep -E '^Dec  1 08' auth.log   ✅ "Dec  1 08:12…"   ❌ "Dec  1 09:01…"
grep -E '^Dec 12' auth.log      ✅ "Dec 12 22:10…"   ❌ "Dec  1 08:12…"
```
- Syslog pads one-digit days: `Dec  1` (two spaces), `Dec 12` (one). Count the spaces before you type.
- Anchor the start only, quote the pattern and name the file. You got those last two right this time.

> [!question]- Self-check: why does `grep -E '^Dec 2' auth.log` print nothing?
> The real lines read "Dec␣␣2". After "Dec␣" the next character is a second space, not "2".

### `+` repeats one thing
🟡 ❌ ❌ ✅ · last slip: picked "xyy" for `^x+y$` · ⚡ preview

```
^ha+$    ✅ "ha" "haaa"    ❌ "haha" "hha" "h"
^x+y$    ✅ "xy" "xxxy"    ❌ "xyy" "xyxy" "y"
```
- `+` applies only to the character **right before** it. Point at that character first, then read the rest literally.
- `+` needs at least one. Repeating a chunk needs `(ha)+` (L5).

> [!question]- Self-check: which match `^ab+$`: "ab", "abbb", "aab", "abab"?
> "ab" and "abbb". Only the `b` repeats, and the line must start with one `a`.

### `\w` has no space or punctuation
🟡 ✅ 🟡 ✅ · last slip: said `\w\w\w` matches "--x--"

```
\w\W\w   ✅ "a-b" "a b" "9.9"   ❌ "a_b" "a--b"
```
- `\w` = letters, digits and `_`. No space, `.`, `-` or `!`.
- `\w\w\w` needs three of them **in a row**.

> [!question]- Self-check: does `k\wz` match "k.z"? "k_z"?
> "k_z" only. `.` isn't a word character.

### `$` = very end of the line
🟡 · last slip: said `ok$` prints "ok " (trailing space)

```
ok$   ✅ "ok" "book"   ❌ "ok " "ok!"
```
- `$` sits after the **last** character. A trailing space is a character, so it blocks the match.

> [!question]- Self-check: does `^id\d$` match "id7 " (trailing space)?
> No. After "7" comes a space, not the end of the line.

### A set is one character
❌ · last slip: wrote `[0-59]` to mean "0 to 59"

```
^[0-59]$   ✅ "5" "9"   ❌ "7" "59"
```
- `[0-59]` = one char: a range 0–5, plus 9. Sets can't do numbers bigger than one digit.
- For a whole hour, you often don't need a set at all: `08` already covers 08:00–08:59.

> [!question]- Self-check: does `[1-12]` match "7"?
> No. It's the range 1–1 plus "2", so only "1" or "2".

### `\S` = anything except whitespace
❌ ✅ · last slip: said `a\Sb` matches "a b"

```
x\Sy   ✅ "x.y" "x9y" "x_y"   ❌ "x y" "xy" "x  y"
```
- A capital shortcut is the opposite: `\S` = not whitespace, `\W` = not a word char, `\D` = not a digit.

> [!question]- Self-check: does `x\Wy` match "x-y"? "x_y"?
> "x-y" only. `_` counts as a word char, so `\W` rejects it.

## Parked

_Empty._

## Cleared

- `^`/`$` are line edges, not word edges (`^\d$` = one-digit line) · cleared 2026-12-18
- "Exactly" = wrap in `^…$` (`^port[0-9]$` rejects "port12") · cleared 2026-12-18
- `\d` = one digit, `[0-9]` in GNU `grep -E` · cleared 2026-12-18
- "Anything except x" = `[^x]` (`c[^o]t` hits "c t", not "cot") · cleared 2026-12-13
- Ranges include both ends (`v[0-9]` hits "v0") · cleared 2026-12-10
- Match anywhere in the line (`a.e` hits "area") · cleared 2026-12-09
- `-i` ignores case only (`run` ≠ "Ruin") · cleared 2026-12-09
- `.` matches a space too (`a.b` hits "a b") · cleared 2026-12-09
- `.` = exactly one char (`5.5` rejects "55" and "5..5") · cleared 2026-12-08
- `.` matches digits too (`5.5` hits "505") · cleared 2026-12-08

## Links

- ⬆ [[Mikoshi/Ripperdoc/Regex/Regex|Regex]]
- [[Mikoshi/Ripperdoc/Regex/Quiz|Quiz]]: the live Review Queue · [[Regex Lessons]]
