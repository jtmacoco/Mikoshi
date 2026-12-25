---
title: Regex Debrief
source: "[[Mikoshi/Ripperdoc/Regex/Regex|Regex]]"
tags: [ripperdoc, regex, jacked-in]
created: 2026-12-05
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Regex/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-24 Regex Quiz]]

## Focus

1. Syslog lines ❌ ❌ 🟡 ❌ ❌ 🟡 ❌ ❌ ❌
2. `\d` in GNU `grep -E` ❌ ✅ 🟡 🟡 ✅ (one ✅ from clearing)
3. `\$`: a literal dollar sign ❌ ✅ (one ✅ from clearing)

## Notes

### Syslog lines: day, `.*`, file
❌ ❌ 🟡 ❌ ❌ 🟡 ❌ ❌ ❌ · last slip: `"Dec +1 invalid user"`, no `.*` and no file name

```
grep -E 'Dec +1 invalid user' auth.log      # → nothing, time and host are in between
grep -E '^Dec +1 .*invalid user' auth.log   # → 3 lines
grep -Ec '^Dec +2 ' auth.log                # → 4, -c counts
```
- Shape: `^date .*text`, then the file name.
- Syslog pads one-digit days (`Dec  2`, but `Dec 12`). ` +` takes either.
- `.*` jumps over whatever sits between the day and your text.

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
❌ ✅ 🟡 🟡 ✅ · last slip: said `^port \d+$` fails; it prints "port d" and "port ddd"

```
grep -E 'v[0-9]'   ✅ "v7"
grep -E 'v\d'      ✅ "vd" (!)   ❌ "v7"
```
- GNU `grep -E` warns "stray \ before d" and then matches a plain "d". It doesn't fail.
- Use `[0-9]`. `\d` is fine in `grep -P`, `rg` and Python.

> [!question]- Self-check: in GNU `grep -E`, which line does `^x\d{2}$` match, "x42" or "xdd"?
> "xdd". `\d` is a plain "d" there, so `\d{2}` = "dd".

### "Exactly n" is `{n}`
🟡 · last slip: wrote `:\d{1,2}$` for two-digit minutes, which lets "8:5" in

```
^\d{1,2}:\d{2}$     ✅ "8:05" "23:59"   ❌ "8:5"
^\d{1,2}:\d{1,2}$   ✅ "8:05" "8:5"
```
- `{1,2}` = one or two. `{2}` = two, no less.

> [!question]- Self-check: which one matches "7", `^\d{1,3}$` or `^\d{3}$`?
> `^\d{1,3}$`. The other needs three digits.

### Close every set
🟡 · last slip: wrote `^\$[0-9+$`, which is an error

```
^[0-9]+$   ✅ "42"
^[0-9+$    ❌ error: unmatched [
```
- The repeat goes after the `]`. Inside the set, `+` is just a plus sign.

> [!question]- Self-check: what does `[0-9+]` match?
> One character: a digit or a "+".

### `\$`: a literal dollar sign
❌ ✅ · last slip: wrote `^$\d+` for a price, which matches nothing

```
^\$\d+$   ✅ "$5" "$12"   ❌ "5"
^$\d+$    ❌ everything
```
- A bare `$` is always the end of the line, so nothing can come after it.

> [!question]- Self-check: which pattern finds a line that ends in a dollar sign?
> `\$$`. The first is the character, the second is the anchor.

### Required parts: no `?` or `*`
❌ ✅ · last slip: used `\.?\d*` for cents, which lets "$12" and "$12.5" through

```
^\d+\.\d{2}$   ✅ "12.50"   ❌ "12" "12.5"
^\d+\.?\d*$    ✅ "12.50" "12" "12.5"
```
- `?` and `*` both allow zero, so that part can be missing.
- Must be there: no repeat, `+` or `{n}`. Check your pattern against the should-NOT list.

> [!question]- Self-check: does `^v\d+\.?\d*$` match "v2"?
> Yes. The dot and the last digits are both optional.

## Parked

_Empty._

## Cleared

- `grep -o` keeps going after a match (`[0-9]{1,2}` on "123" → "12", "3") · cleared 2026-12-24
- `*` = zero or more of the one char before it (`^go*l$` hits "gl", not "goal") · cleared 2026-12-22
- `grep -o` prints only the matched part ("42", not "b42") · cleared 2026-12-22
- `{n,m}` stops at m (`[0-9]{2,3}` on "2077" → "207") · cleared 2026-12-22
- "Ends with" = `$` only; `^…$` = whole line (`[0-9][0-9]$` hits "port 22") · cleared 2026-12-21
- `$` = after the last char; a trailing space blocks it (`ok$` misses "ok ") · cleared 2026-12-21
- A set is one char (`[0-59]` = 0–5 or 9, not "0 to 59") · cleared 2026-12-20
- `+` repeats only the char before it (`^ha+$` hits "haaa", not "haha") · cleared 2026-12-19
- `\w` = letters, digits, `_` only (`a\wb` misses "a-b", "a b") · cleared 2026-12-19
- `\S` = anything but whitespace (`x\S1` hits "x-1", not "x 1") · cleared 2026-12-19

## Links

- ⬆ [[Mikoshi/Ripperdoc/Regex/Regex|Regex]]
- [[Mikoshi/Ripperdoc/Regex/Quiz|Quiz]]: the live Review Queue · [[Regex Lessons]]
