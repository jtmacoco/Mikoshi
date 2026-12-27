---
title: Regex Debrief
source: "[[Mikoshi/Ripperdoc/Regex/Regex|Regex]]"
tags: [ripperdoc, regex, jacked-in]
created: 2026-12-05
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Regex/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-26 Regex Quiz]]

## Focus

1. Syslog lines ❌ ❌ 🟡 ❌ ❌ 🟡 ❌ ❌ ❌ ✅ (one ✅ from clearing)
2. "Exactly n" is `{n}` 🟡 ✅ 🟡
3. Close every set 🟡 ✅ (one ✅ from clearing)

## Notes

### Syslog lines: day, `.*`, file
❌ ❌ 🟡 ❌ ❌ 🟡 ❌ ❌ ❌ ✅ · last slip: `"Dec +1 invalid user"`, no `.*` and no file name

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

### "Exactly n" is `{n}`
🟡 ✅ 🟡 · last slip: wrote `\.\d{2,}$` for two decimals, which lets "$5.000" in

```
^\d+\.\d{2}$     ✅ "5.00"   ❌ "5.0" "5.000"
^\d+\.\d{2,}$    ✅ "5.00" "5.000"   ❌ "5.0"
^\d+\.\d{1,2}$   ✅ "5.00" "5.0"   ❌ "5.000"
```
- A comma always means a range: `{2,}` = two or more, `{1,2}` = one or two.
- The word "exactly" means no comma.

> [!question]- Self-check: which one rejects "2077", `^\d{3,}$` or `^\d{3}$`?
> `^\d{3}$`. The other takes three or more digits.

### Close every set
🟡 ✅ · last slip: wrote `^\$[0-9+$`, which is an error

```
^[0-9]+$   ✅ "42"
^[0-9+$    ❌ error: unmatched [
```
- The repeat goes after the `]`. Inside the set, `+` is just a plus sign.

> [!question]- Self-check: what does `[0-9+]` match?
> One character: a digit or a "+".

## Parked

_Empty._

## Cleared

- `\d` in GNU `grep -E` matches a plain "d"; use `[0-9]` (`^x\d$` hits "xd", not "x7") · cleared 2026-12-26
- `\$` = a real dollar sign; a bare `$` is the line end (`^\$\d+$` hits "$5") · cleared 2026-12-26
- Required parts can't use `?` or `*` (`\.?\d*` lets "12" through; `\.\d{2}` doesn't) · cleared 2026-12-26
- `grep -o` keeps going after a match (`[0-9]{1,2}` on "123" → "12", "3") · cleared 2026-12-24
- `*` = zero or more of the one char before it (`^go*l$` hits "gl", not "goal") · cleared 2026-12-22
- `grep -o` prints only the matched part ("42", not "b42") · cleared 2026-12-22
- `{n,m}` stops at m (`[0-9]{2,3}` on "2077" → "207") · cleared 2026-12-22
- "Ends with" = `$` only; `^…$` = whole line (`[0-9][0-9]$` hits "port 22") · cleared 2026-12-21
- `$` = after the last char; a trailing space blocks it (`ok$` misses "ok ") · cleared 2026-12-21
- A set is one char (`[0-59]` = 0–5 or 9, not "0 to 59") · cleared 2026-12-20

## Links

- ⬆ [[Mikoshi/Ripperdoc/Regex/Regex|Regex]]
- [[Mikoshi/Ripperdoc/Regex/Quiz|Quiz]]: the live Review Queue · [[Regex Lessons]]
