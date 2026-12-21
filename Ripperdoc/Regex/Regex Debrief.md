---
title: Regex Debrief
source: "[[Mikoshi/Ripperdoc/Regex/Regex|Regex]]"
tags: [ripperdoc, regex, jacked-in]
created: 2026-12-05
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Regex/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-20 Regex Quiz]]

## Focus

1. Syslog day padding ❌ ❌ 🟡 ❌ ❌ 🟡
2. `*`: zero or more ❌
3. `\d` in GNU `grep -E` ❌ ✅ (one ✅ from clearing)

## Notes

### Syslog day padding
❌ ❌ 🟡 ❌ ❌ 🟡 · last slip: `" Dec +1 …"`, a leading space before `Dec`, so 0 lines

```
grep -Ec '^Dec  1 .*Failed password' auth.log   # → 5
grep -Ec '^Dec +1 .*Failed password' auth.log   # → 5, ` +` eats the padding
grep -Ec ' Dec +1 .*Failed password' auth.log   # → 0, nothing comes before "Dec"
```
- Syslog pads one-digit days: `Dec  1` (two spaces), `Dec 12` (one).
- Lines *start* with "Dec". Anchor with `^`, don't put a space in front.

> [!question]- Self-check: why does `grep -E '^Dec 2' auth.log` print nothing?
> The real lines read "Dec␣␣2". After "Dec␣" the next character is a second space, not "2".

### `*`: zero or more
❌ · last slip: picked "gool!" and "goal" for `^go*l$`, the exact non-matches

```
^go*l$   ✅ "gl" "gol" "goool"   ❌ "goal" "gool!"
```
- `*` repeats only the one char before it, and zero counts.
- `*` isn't a glob. It never means "anything" on its own. That's `.*`.

> [!question]- Self-check: does `^ab*$` match "a"?
> Yes. `b*` allows zero b's. It also matches "ab" but not "abc".

### `grep -o` prints only the match
❌ · last slip: said "b42", "c2077" for a digits-only pattern

```bash
grep -Eo '[0-9]+' <<< 'b42 c7'    # 42 and 7, one per line
```
- `-o` prints just the characters the pattern matched, one match per line.
- If the pattern has no letters, the output has no letters.

> [!question]- Self-check: what does `grep -Eo 'id=[0-9]+' <<< 'x id=7 y'` print?
> `id=7`. Only the matched part, not "x" or "y".

### `{n,m}` stops at m
❌ · last slip: let `{2,3}` take all four digits of "2077"

```bash
grep -Eo '[0-9]{2,3}' <<< 'a7 b42 c2077'   # 42, 207 (the lone 7 is too short)
```
- `{2,3}` = at least 2, at most 3. Leftovers start a new match only if they're long enough.

> [!question]- Self-check: what does `grep -Eo '[0-9]{2}' <<< '12345'` print?
> `12` and `34`. The last "5" is alone, so it doesn't match.

### `\d` in GNU `grep -E`
❌ ✅ · last slip: wrote `10:\d\d` in a `grep -E` command

```
grep -E 'v[0-9]'   ✅ "v7"
grep -E 'v\d'      ✅ "vd" (!)   ❌ "v7"
```
- GNU `grep -E` warns "stray \ before d" and matches a plain "d". Use `[0-9]`.
- `\d` is fine in `grep -P`, `rg` and Python.

> [!question]- Self-check: how many lines does `grep -E '\d\d:' auth.log` print?
> Zero. It looks for the text "dd:", which never appears.

### "Ends with" keeps `$`
🟡 ✅ · last slip: fixed `^[0-9][0-9]$` by dropping both anchors

```
[0-9][0-9]$    ✅ "port 22" "id 07"   ❌ "22 ports" "port 2"
^[0-9][0-9]$   ✅ "22"                ❌ "port 22"
```
- `^…$` = the whole line is exactly that, not "starts and ends with".
- Starts with → `^` only. Ends with → `$` only. Exactly → both.

> [!question]- Self-check: write "line ends with .log".
> `\.log$`. No `^`, and the dot is escaped.

### `$` = very end of the line
🟡 ✅ · last slip: said `ok$` prints "ok " (trailing space)

```
ok$   ✅ "ok" "book"   ❌ "ok " "ok!"
```
- `$` sits after the **last** character. A trailing space is a character, so it blocks the match.

> [!question]- Self-check: does `^id\d$` match "id7 " (trailing space)?
> No. After "7" comes a space, not the end of the line.

## Parked

_Empty._

## Cleared

- A set is one char (`[0-59]` = 0–5 or 9, not "0 to 59") · cleared 2026-12-20
- `+` repeats only the char before it (`^ha+$` hits "haaa", not "haha") · cleared 2026-12-19
- `\w` = letters, digits, `_` only (`a\wb` misses "a-b", "a b") · cleared 2026-12-19
- `\S` = anything but whitespace (`x\S1` hits "x-1", not "x 1") · cleared 2026-12-19
- `^`/`$` are line edges, not word edges (`^\d$` = one-digit line) · cleared 2026-12-18
- "Exactly" = wrap in `^…$` (`^port[0-9]$` rejects "port12") · cleared 2026-12-18
- "Anything except x" = `[^x]` (`c[^o]t` hits "c t", not "cot") · cleared 2026-12-13
- Ranges include both ends (`v[0-9]` hits "v0") · cleared 2026-12-10
- Match anywhere in the line (`a.e` hits "area") · cleared 2026-12-09
- `-i` ignores case only (`run` ≠ "Ruin") · cleared 2026-12-09

## Links

- ⬆ [[Mikoshi/Ripperdoc/Regex/Regex|Regex]]
- [[Mikoshi/Ripperdoc/Regex/Quiz|Quiz]]: the live Review Queue · [[Regex Lessons]]
