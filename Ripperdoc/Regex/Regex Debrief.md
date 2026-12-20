---
title: Regex Debrief
source: "[[Mikoshi/Ripperdoc/Regex/Regex|Regex]]"
tags: [ripperdoc, regex, jacked-in]
created: 2026-12-05
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Regex/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-19 Regex Quiz]]

## Focus

1. Syslog day padding ❌ ❌ 🟡 ❌ ❌
2. `\d` in GNU `grep -E` ❌
3. `$` = very end of the line 🟡 ✅ (one ✅ from clearing)

## Notes

### Syslog day padding
❌ ❌ 🟡 ❌ ❌ · last slip: one space in `Dec 1` again, plus `-10:59` as a time range

```
grep -E '^Dec  1 10' auth.log   ✅ "Dec  1 10:02…"   ❌ "Dec  1 09:01…"
grep -E '^Dec 12' auth.log      ✅ "Dec 12 22:10…"   ❌ "Dec  1 08:12…"
```
- Syslog pads one-digit days: `Dec  1` (two spaces), `Dec 12` (one). Count the spaces before you type.
- No ranges in regex: "the 10 o'clock hour" is just `10` in the hour spot.

> [!question]- Self-check: why does `grep -E '^Dec 2' auth.log` print nothing?
> The real lines read "Dec␣␣2". After "Dec␣" the next character is a second space, not "2".

### `\d` in GNU `grep -E`
❌ · last slip: wrote `10:\d\d` in a `grep -E` command

```
grep -E 'v[0-9]'   ✅ "v7"
grep -E 'v\d'      ✅ "vd" (!)   ❌ "v7"
```
- GNU `grep -E` warns "stray \ before d" and matches a plain "d". Use `[0-9]`.
- `\d` is fine in `grep -P`, `rg` and Python.

> [!question]- Self-check: how many lines does `grep -E '\d\d:' auth.log` print?
> Zero. It looks for the text "dd:", which never appears.

### "Ends with" keeps `$`
🟡 · last slip: fixed `^[0-9][0-9]$` by dropping both anchors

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

### A set is one character
❌ ✅ · last slip: wrote `[0-59]` to mean "0 to 59"

```
^[0-59]$   ✅ "5" "9"   ❌ "7" "59"
```
- `[0-59]` = one char: a range 0–5, plus 9. Sets can't do numbers bigger than one digit.
- For a whole hour, you often don't need a set at all: `08` already covers 08:00–08:59.

> [!question]- Self-check: does `[1-12]` match "7"?
> No. It's the range 1–1 plus "2", so only "1" or "2".

## Parked

_Empty._

## Cleared

- `+` repeats only the char before it (`^ha+$` hits "haaa", not "haha") · cleared 2026-12-19
- `\w` = letters, digits, `_` only (`a\wb` misses "a-b", "a b") · cleared 2026-12-19
- `\S` = anything but whitespace (`x\S1` hits "x-1", not "x 1") · cleared 2026-12-19
- `^`/`$` are line edges, not word edges (`^\d$` = one-digit line) · cleared 2026-12-18
- "Exactly" = wrap in `^…$` (`^port[0-9]$` rejects "port12") · cleared 2026-12-18
- "Anything except x" = `[^x]` (`c[^o]t` hits "c t", not "cot") · cleared 2026-12-13
- Ranges include both ends (`v[0-9]` hits "v0") · cleared 2026-12-10
- Match anywhere in the line (`a.e` hits "area") · cleared 2026-12-09
- `-i` ignores case only (`run` ≠ "Ruin") · cleared 2026-12-09
- `.` matches a space too (`a.b` hits "a b") · cleared 2026-12-09

## Links

- ⬆ [[Mikoshi/Ripperdoc/Regex/Regex|Regex]]
- [[Mikoshi/Ripperdoc/Regex/Quiz|Quiz]]: the live Review Queue · [[Regex Lessons]]
