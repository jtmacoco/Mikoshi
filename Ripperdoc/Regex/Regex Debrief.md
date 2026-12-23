---
title: Regex Debrief
source: "[[Mikoshi/Ripperdoc/Regex/Regex|Regex]]"
tags: [ripperdoc, regex, jacked-in]
created: 2026-12-05
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Regex/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-22 Regex Quiz]]

## Focus

1. Syslog day padding ❌ ❌ 🟡 ❌ ❌ 🟡 ❌ ❌
2. `\d` in GNU `grep -E` ❌ ✅ 🟡 🟡
3. `grep -o` keeps going after a match 🟡 ✅ (one ✅ from clearing)

## Notes

### Syslog day padding
❌ ❌ 🟡 ❌ ❌ 🟡 ❌ ❌ · last slip: spacing right, but wrong day, no `.*Accepted`, no file name

```
grep -Ec '^Dec  2 ' auth.log    # → 4
grep -Ec '^Dec +2 ' auth.log    # → 4, ` +` eats the padding
grep -Ec ' Dec +2 ' auth.log    # → 0, nothing comes before "Dec"
grep -E '^Dec +1 .*Accepted' auth.log   # prints 2 logins
```
- Syslog pads one-digit days: `Dec  2` (two spaces), `Dec 12` (one).
- Lines *start* with "Dec". Anchor with `^`, don't put a space in front.
- Then finish the job: a space after the day (`1 ` keeps "Dec 12" out), `.*word` to filter, the file name.

> [!info]- New to this?
> Syslog keeps the day two characters wide so the columns line up. Days 1–9 get a space in front of them: "Dec" + space + pad space + "2". Day 12 needs no pad: "Dec" + space + "12".
>
> | Day | Looks like | Pattern |
> |---|---|---|
> | 2 | `Dec··2·03:14` | `^Dec  2 ` or `^Dec +2 ` |
> | 12 | `Dec·12·22:10` | `^Dec 12 ` |
>
> Build it left to right: `^` (line start), `Dec`, the spaces, the day, then one space. Add `-c` to count instead of print.

> [!question]- Self-check: why does `grep -E '^Dec 2' auth.log` print nothing?
> The real lines read "Dec␣␣2". After "Dec␣" the next character is a second space, not "2".

### `\d` in GNU `grep -E`
❌ ✅ 🟡 🟡 · last slip: said `^port \d+$` fails; it prints "port d" and "port ddd"

```
grep -E 'v[0-9]'   ✅ "v7"
grep -E 'v\d'      ✅ "vd" (!)   ❌ "v7"
```
- GNU `grep -E` warns "stray \ before d" and then matches a plain "d". It doesn't fail.
- Use `[0-9]`. `\d` is fine in `grep -P`, `rg` and Python.

> [!question]- Self-check: in GNU `grep -E`, which line does `^x\d{2}$` match, "x42" or "xdd"?
> "xdd". `\d` is a plain "d" there, so `\d{2}` = "dd".

### `\$`: a literal dollar sign
❌ · last slip: wrote `^$\d+` for a price, which matches nothing

```
^\$\d+$   ✅ "$5" "$12"   ❌ "5"
^$\d+$    ❌ everything
```
- A bare `$` is always the end of the line, so nothing can come after it.

> [!question]- Self-check: which pattern finds a line that ends in a dollar sign?
> `\$$`. The first is the character, the second is the anchor.

### Required parts: no `?` or `*`
❌ · last slip: used `\.?\d*` for cents, which lets "$12" and "$12.5" through

```
^\d+\.\d{2}$   ✅ "12.50"   ❌ "12" "12.5"
^\d+\.?\d*$    ✅ "12.50" "12" "12.5"
```
- `?` and `*` both allow zero, so that part can be missing.
- Must be there: no repeat, `+` or `{n}`. Check your pattern against the should-NOT list.

> [!question]- Self-check: does `^v\d+\.?\d*$` match "v2"?
> Yes. The dot and the last digits are both optional.

### `grep -o` keeps going after a match
🟡 ✅ · last slip: said "5, 12" for `[0-9]{1,2}` on 'x5 y123', missed the "3"

```bash
grep -Eo '[0-9]{1,2}' <<< 'x5 y123'   # 5, 12, 3
```
- After a match, grep goes on from where it stopped. A leftover that fits makes its own match.

> [!question]- Self-check: what does `grep -Eo '[a-z]{1,3}' <<< 'hello'` print?
> `hel` and `lo`. "lo" is 2 letters, which fits `{1,3}`.

## Parked

_Empty._

## Cleared

- `*` = zero or more of the one char before it (`^go*l$` hits "gl", not "goal") · cleared 2026-12-22
- `grep -o` prints only the matched part ("42", not "b42") · cleared 2026-12-22
- `{n,m}` stops at m (`[0-9]{2,3}` on "2077" → "207") · cleared 2026-12-22
- "Ends with" = `$` only; `^…$` = whole line (`[0-9][0-9]$` hits "port 22") · cleared 2026-12-21
- `$` = after the last char; a trailing space blocks it (`ok$` misses "ok ") · cleared 2026-12-21
- A set is one char (`[0-59]` = 0–5 or 9, not "0 to 59") · cleared 2026-12-20
- `+` repeats only the char before it (`^ha+$` hits "haaa", not "haha") · cleared 2026-12-19
- `\w` = letters, digits, `_` only (`a\wb` misses "a-b", "a b") · cleared 2026-12-19
- `\S` = anything but whitespace (`x\S1` hits "x-1", not "x 1") · cleared 2026-12-19
- `^`/`$` are line edges, not word edges (`^\d$` = one-digit line) · cleared 2026-12-18

## Links

- ⬆ [[Mikoshi/Ripperdoc/Regex/Regex|Regex]]
- [[Mikoshi/Ripperdoc/Regex/Quiz|Quiz]]: the live Review Queue · [[Regex Lessons]]
