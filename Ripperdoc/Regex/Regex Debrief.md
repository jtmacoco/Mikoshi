---
title: Regex Debrief
source: "[[Mikoshi/Ripperdoc/Regex/Regex|Regex]]"
tags: [ripperdoc, regex, jacked-in]
created: 2026-12-05
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Regex/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-27 Regex Quiz]]

## Focus

1. `*` allows zero ❌ ✅ ✅ ❌
2. `grep -o` ❌ ✅ ✅ 🟡
3. "Exactly n" is `{n}` 🟡 ✅ 🟡 ✅ (one ✅ from clearing)

## Notes

### `*`: zero or more
❌ ✅ ✅ ❌ · last slip: left out the bare "x" matches from `x[0-9]*`

```
grep -Eo 'x[0-9]*' <<< 'x12 9x'    # → x12, x
grep -Eo 'x[0-9]+' <<< 'x12 9x'    # → x12
```
- Zero counts, so `x[0-9]*` is happy with just "x".
- Need at least one? Use `+`.

> [!question]- Self-check: what does `grep -Eo 'a[0-9]*' <<< 'a5 ba'` print?
> "a5" and "a". The second "a" has zero digits after it, which is fine for `*`.

### `grep -o`: print only the match
❌ ✅ ✅ 🟡 · last slip: right pattern, but no `-o`, so it prints whole lines

```bash
grep -E  '0x[0-9A-F]+' snippet.c   # → #define RAM_SLOTS 0x10 …
grep -Eo '0x[0-9A-F]+' snippet.c   # → 0x10, 0x2, 0x6, 0xA
```
- "Only the …" or "just the …" in the question means `-o`.

> [!question]- Self-check: how do you print just the `id=42` parts of `access.log`?
> `grep -Eo 'id=[0-9]+' access.log`

### "Exactly n" is `{n}`
🟡 ✅ 🟡 ✅ · last slip: wrote `\.\d{2,}$` for two decimals, which lets "$5.000" in

```
^\d+\.\d{2}$     ✅ "5.00"   ❌ "5.0" "5.000"
^\d+\.\d{2,}$    ✅ "5.00" "5.000"   ❌ "5.0"
^\d+\.\d{1,2}$   ✅ "5.00" "5.0"   ❌ "5.000"
```
- A comma always means a range: `{2,}` = two or more, `{1,2}` = one or two.
- The word "exactly" means no comma.

> [!question]- Self-check: which one rejects "2077", `^\d{3,}$` or `^\d{3}$`?
> `^\d{3}$`. The other takes three or more digits.

## Parked

_Empty._

## Cleared

- Syslog lines: `^date .*text`, then the file; ` +` takes the padding (`^Dec +2 .*Accepted`) · cleared 2026-12-27
- Close every set before its repeat (`[0-9]+`, not `[0-9+`) · cleared 2026-12-27
- `\d` in GNU `grep -E` matches a plain "d"; use `[0-9]` (`^x\d$` hits "xd", not "x7") · cleared 2026-12-26
- `\$` = a real dollar sign; a bare `$` is the line end (`^\$\d+$` hits "$5") · cleared 2026-12-26
- Required parts can't use `?` or `*` (`\.?\d*` lets "12" through; `\.\d{2}` doesn't) · cleared 2026-12-26
- `grep -o` keeps going after a match (`[0-9]{1,2}` on "123" → "12", "3") · cleared 2026-12-24
- `{n,m}` stops at m (`[0-9]{2,3}` on "2077" → "207") · cleared 2026-12-22
- "Ends with" = `$` only; `^…$` = whole line (`[0-9][0-9]$` hits "port 22") · cleared 2026-12-21
- `$` = after the last char; a trailing space blocks it (`ok$` misses "ok ") · cleared 2026-12-21
- A set is one char (`[0-59]` = 0–5 or 9, not "0 to 59") · cleared 2026-12-20

## Links

- ⬆ [[Mikoshi/Ripperdoc/Regex/Regex|Regex]]
- [[Mikoshi/Ripperdoc/Regex/Quiz|Quiz]]: the live Review Queue · [[Regex Lessons]]
