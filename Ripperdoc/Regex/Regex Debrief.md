---
title: Regex Debrief
source: "[[Mikoshi/Ripperdoc/Regex/Regex|Regex]]"
tags: [ripperdoc, regex, jacked-in]
created: 2026-12-05
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Regex/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-28 Regex Quiz]]

## Focus

1. Greedy `.*` 🟡 ❌
2. `*` allows zero ❌ ✅ ✅ ❌ ✅
3. `grep -o` ❌ ✅ ✅ 🟡 ✅ (one ✅ from clearing)

## Notes

### Greedy `.*`: stop at the first one
🟡 ❌ · last slip: skipped fixing `user=.*;`, which ran to the last `;`

```bash
grep -Eo 'user=.*;'    <<< 'user=v; ram=8;'   # → user=v; ram=8;
grep -Eo 'user=[^;]*;' <<< 'user=v; ram=8;'   # → user=v;
```
- `.*` and `.+` take as much as they can, up to the **last** stop character.
- Put the character you want to stop at in `[^ ]`: `[^;]*`, `[^ ]+`, `"[^"]*"`.

> [!info]- New to this?
> `[^;]` is one character that isn't `;`. With `*` it keeps going until it meets a `;`, so it can't run past the first one. It works in every tool, unlike lazy `.*?`.

> [!question]- Self-check: how do you get only `id=42,` from "id=42, ok, done,"?
> `grep -Eo 'id=[^,]*,'`. With `id=.*,` you get the whole line.

### `*`: zero or more
❌ ✅ ✅ ❌ ✅ · last slip: left out the bare "x" matches from `x[0-9]*`

```bash
grep -Eo 'x[0-9]*' <<< 'x12 9x'    # → x12, x
grep -Eo 'x[0-9]+' <<< 'x12 9x'    # → x12
```
- Zero counts, so `x[0-9]*` is happy with just "x".
- Need at least one? Use `+`.

> [!question]- Self-check: what does `grep -Eo 'a[0-9]*' <<< 'a5 ba'` print?
> "a5" and "a". The second "a" has zero digits after it, which is fine for `*`.

### `grep -o`: print only the match
❌ ✅ ✅ 🟡 ✅ · last slip: right pattern, but no `-o`, so it prints whole lines

```bash
grep -E  '0x[0-9A-F]+' snippet.c   # → #define RAM_SLOTS 0x10 …
grep -Eo '0x[0-9A-F]+' snippet.c   # → 0x10, 0x2, 0x6, 0xA
```
- "Only the …" or "just the …" in the question means `-o`.
- Everything in the pattern gets printed, so leave out quotes you don't want. End with the file name.

> [!question]- Self-check: how do you print just the `id=42` parts of `access.log`?
> `grep -Eo 'id=[0-9]+' access.log`

### `^a|b$`: the OR splits the anchors
🟡 · last slip: read `^sudo|root$` as "anything with sudo or root"

```
^sudo|root$      ✅ "sudoku night" "su root"   ❌ "run sudo now" "root shell"
^(sudo|root)$    ✅ "sudo" "root"              ❌ "sudoku night" "su root"
```
- Without parentheses: starts with the left side OR ends with the right side.
- `^(a|b)$` = the whole line is exactly a or b.

> [!question]- Self-check: does `^GET|200$` match "GET /x 404"?
> Yes. It starts with "GET", and that side is enough on its own.

### Lazy `.*?`: shortest match
🟡 · last slip: stopped after "[ok]" and left out "[fail]"

```bash
grep -Eo '\[.*\]'  <<< '[ok] ping [fail]'   # → [ok] ping [fail]
grep -Po '\[.*?\]' <<< '[ok] ping [fail]'   # → [ok], [fail]
```
- Lazy makes each match shorter. `-o` still prints every match on the line.
- Needs `grep -P`, `rg` or Python, not GNU `grep -E`.

> [!question]- Self-check: what does `grep -Po '<.+?>' <<< '<a> x <b>'` print?
> "<a>" and "<b>", one per line.

### `\1`: the same text again
❌ · last slip: picked "abab" for `([a-z])\1` · ⚡ preview

```
([a-z])\1       ✅ "book" "hello" "noon"   ❌ "abab" "radar"
([a-z]{2})\1    ✅ "abab"                  ❌ "book"
```
- `\1` = exactly what group 1 just matched, right after it.

> [!info]- New to this?
> In "book", the group grabs "o", then `\1` needs another "o" next. In "abab", the group grabs "a", but the next letter is "b", so it fails there and at every other letter.

> [!question]- Self-check: does `([0-9])\1` match "8080"? And "7700"?
> "8080" no, no digit is doubled. "7700" yes, because of "77".

## Parked

_Empty._

## Cleared

- "Exactly n" is `{n}`, no comma (`\.\d{2}$` hits "5.00", not "5.0" or "5.000") · cleared 2026-12-28
- Syslog lines: `^date .*text`, then the file; ` +` takes the padding (`^Dec +2 .*Accepted`) · cleared 2026-12-27
- Close every set before its repeat (`[0-9]+`, not `[0-9+`) · cleared 2026-12-27
- `\d` in GNU `grep -E` matches a plain "d"; use `[0-9]` (`^x\d$` hits "xd", not "x7") · cleared 2026-12-26
- `\$` = a real dollar sign; a bare `$` is the line end (`^\$\d+$` hits "$5") · cleared 2026-12-26
- Required parts can't use `?` or `*` (`\.?\d*` lets "12" through; `\.\d{2}` doesn't) · cleared 2026-12-26
- `grep -o` keeps going after a match (`[0-9]{1,2}` on "123" → "12", "3") · cleared 2026-12-24
- `{n,m}` stops at m (`[0-9]{2,3}` on "2077" → "207") · cleared 2026-12-22
- "Ends with" = `$` only; `^…$` = whole line (`[0-9][0-9]$` hits "port 22") · cleared 2026-12-21
- `$` = after the last char; a trailing space blocks it (`ok$` misses "ok ") · cleared 2026-12-21

## Links

- ⬆ [[Mikoshi/Ripperdoc/Regex/Regex|Regex]]
- [[Mikoshi/Ripperdoc/Regex/Quiz|Quiz]]: the live Review Queue · [[Regex Lessons]]
