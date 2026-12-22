---
title: Regex Debrief
source: "[[Mikoshi/Ripperdoc/Regex/Regex|Regex]]"
tags: [ripperdoc, regex, jacked-in]
created: 2026-12-05
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Regex/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-21 Regex Quiz]]

## Focus

1. Syslog day padding ❌ ❌ 🟡 ❌ ❌ 🟡 ❌
2. `\d` in GNU `grep -E` ❌ ✅ 🟡
3. `*`: zero or more ❌ ✅ (one ✅ from clearing)

## Notes

### Syslog day padding
❌ ❌ 🟡 ❌ ❌ 🟡 ❌ · last slip: skipped the `Dec  2` count

```
grep -Ec '^Dec  2 ' auth.log    # → 4
grep -Ec '^Dec +2 ' auth.log    # → 4, ` +` eats the padding
grep -Ec ' Dec +2 ' auth.log    # → 0, nothing comes before "Dec"
```
- Syslog pads one-digit days: `Dec  2` (two spaces), `Dec 12` (one).
- Lines *start* with "Dec". Anchor with `^`, don't put a space in front.
- A space after the day keeps `Dec  20`–`29` out.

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
❌ ✅ 🟡 · last slip: said `^id=\d{3}$` errors out; it quietly matches "id=ddd"

```
grep -E 'v[0-9]'   ✅ "v7"
grep -E 'v\d'      ✅ "vd" (!)   ❌ "v7"
```
- GNU `grep -E` warns "stray \ before d" and then matches a plain "d". It doesn't fail.
- Use `[0-9]`. `\d` is fine in `grep -P`, `rg` and Python.

> [!question]- Self-check: in GNU `grep -E`, which line does `^x\d{2}$` match, "x42" or "xdd"?
> "xdd". `\d` is a plain "d" there, so `\d{2}` = "dd".

### `grep -o` keeps going after a match
🟡 · last slip: said "5, 12" for `[0-9]{1,2}` on 'x5 y123', missed the "3"

```bash
grep -Eo '[0-9]{1,2}' <<< 'x5 y123'   # 5, 12, 3
```
- After a match, grep goes on from where it stopped. A leftover that fits makes its own match.

> [!question]- Self-check: what does `grep -Eo '[a-z]{1,3}' <<< 'hello'` print?
> `hel` and `lo`. "lo" is 2 letters, which fits `{1,3}`.

### `*`: zero or more
❌ ✅ · last slip: picked "gool!" and "goal" for `^go*l$`, the exact non-matches

```
^go*l$   ✅ "gl" "gol" "goool"   ❌ "goal" "gool!"
```
- `*` repeats only the one char before it, and zero counts.
- `*` isn't a glob. It never means "anything" on its own. That's `.*`.

> [!question]- Self-check: does `^ab*$` match "a"?
> Yes. `b*` allows zero b's. It also matches "ab" but not "abc".

### `grep -o` prints only the match
❌ ✅ · last slip: said "b42", "c2077" for a digits-only pattern

```bash
grep -Eo '[0-9]+' <<< 'b42 c7'    # 42 and 7, one per line
```
- `-o` prints just the characters the pattern matched, one match per line.
- If the pattern has no letters, the output has no letters.

> [!question]- Self-check: what does `grep -Eo 'id=[0-9]+' <<< 'x id=7 y'` print?
> `id=7`. Only the matched part, not "x" or "y".

### `{n,m}` stops at m
❌ ✅ · last slip: let `{2,3}` take all four digits of "2077"

```bash
grep -Eo '[0-9]{2,3}' <<< 'a7 b42 c2077'   # 42, 207 (the lone 7 is too short)
```
- `{2,3}` = at least 2, at most 3. Leftovers start a new match only if they're long enough.

> [!question]- Self-check: what does `grep -Eo '[0-9]{2}' <<< '12345'` print?
> `12` and `34`. The last "5" is alone, so it doesn't match.

## Parked

_Empty._

## Cleared

- "Ends with" = `$` only; `^…$` = whole line (`[0-9][0-9]$` hits "port 22") · cleared 2026-12-21
- `$` = after the last char; a trailing space blocks it (`ok$` misses "ok ") · cleared 2026-12-21
- A set is one char (`[0-59]` = 0–5 or 9, not "0 to 59") · cleared 2026-12-20
- `+` repeats only the char before it (`^ha+$` hits "haaa", not "haha") · cleared 2026-12-19
- `\w` = letters, digits, `_` only (`a\wb` misses "a-b", "a b") · cleared 2026-12-19
- `\S` = anything but whitespace (`x\S1` hits "x-1", not "x 1") · cleared 2026-12-19
- `^`/`$` are line edges, not word edges (`^\d$` = one-digit line) · cleared 2026-12-18
- "Exactly" = wrap in `^…$` (`^port[0-9]$` rejects "port12") · cleared 2026-12-18
- "Anything except x" = `[^x]` (`c[^o]t` hits "c t", not "cot") · cleared 2026-12-13
- Ranges include both ends (`v[0-9]` hits "v0") · cleared 2026-12-10

## Links

- ⬆ [[Mikoshi/Ripperdoc/Regex/Regex|Regex]]
- [[Mikoshi/Ripperdoc/Regex/Quiz|Quiz]]: the live Review Queue · [[Regex Lessons]]
