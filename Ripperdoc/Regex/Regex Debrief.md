---
title: Regex Debrief
source: "[[Mikoshi/Ripperdoc/Regex/Regex|Regex]]"
tags: [ripperdoc, regex, jacked-in]
created: 2026-12-05
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Regex/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-30 Regex Quiz]]

## Focus

1. `*` allows zero ❌ ✅ ✅ ❌ ✅ 🟡 ❌
2. Greedy `.*` 🟡 ❌ ✅ ❌
3. `\1` ❌ ❌ ✅ (one ✅ from clearing)

## Notes

### `*`: zero or more
❌ ✅ ✅ ❌ ✅ 🟡 ❌ · last slip: left out "ls" and picked "ls -la" for `^ls( -[a-z])*$`

```
^v[0-9]+(\.[0-9]+)*$   ✅ "v2" "v2.0" "v2.0.1"   ❌ "v2."
^ls( -[a-z])*$         ✅ "ls" "ls -l" "ls -l -a"    ❌ "ls -la"
```
- Zero counts. A group with `*` can be missing completely.
- Check the shortest string first: drop the `*` part and see what's left.
- Need at least one? Use `+`.

> [!question]- Self-check: does `^id(-[0-9]+)*$` match "id"? And "id-"?
> "id" yes, with zero copies of the group. "id-" no, because each copy needs a digit after the dash.

### Greedy `.*`: stop at the first one
🟡 ❌ ✅ ❌ · last slip: split `id=.*,` into two matches; it's one long one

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

### Lazy `.*?`: shortest match
🟡 ✅ 🟡 · last slip: left the quotes off "hi" and "bye" for `".*?"`

```bash
grep -Eo '\[.*\]'  <<< '[ok] ping [fail]'   # → [ok] ping [fail]
grep -Po '\[.*?\]' <<< '[ok] ping [fail]'   # → [ok], [fail]
```
- Lazy makes each match shorter. `-o` still prints every match on the line.
- Quotes or brackets in the pattern are part of the match, so they get printed.
- Needs `grep -P`, `rg` or Python, not GNU `grep -E`.

> [!question]- Self-check: what does `grep -Po '<.+?>' <<< '<a> x <b>'` print?
> "\<a\>" and "\<b\>", one per line.

### `\1`: the same text again
❌ ❌ ✅ · last slip: picked "abab" and missed "pass" · ⚡ preview

```
([a-z])\1       ✅ "book" "hello" "noon"   ❌ "abab" "radar"
([a-z]{2})\1    ✅ "abab"                  ❌ "book"
```
- `\1` = exactly what group 1 just matched, right after it.

> [!info]- New to this?
> In "book", the group grabs "o", then `\1` needs another "o" next. In "abab", the group grabs "a", but the next letter is "b", so it fails there and at every other letter.

> [!question]- Self-check: does `([0-9])\1` match "8080"? And "7700"?
> "8080" no, no digit is doubled. "7700" yes, because of "77".

### `(ab)+`: copies must touch
❌ · last slip: joined "ab abab" into "ababab"

```bash
grep -Eo '(ab)+' <<< 'ab abab aab'   # → ab, abab, ab
```
- The next copy must start right where the last one ended. A space ends the match.
- `-o` prints each match on its own line, even from inside a longer word.

> [!question]- Self-check: what does `grep -Eo '(no)+' <<< 'nono no'` print?
> "nono" and "no", one per line.

### `?`: zero or one
🟡 · last slip: picked "up12" for `^(up|down)[0-9]?$`

```
^up[0-9]?$   ✅ "up" "up1"          ❌ "up12"
^up[0-9]*$   ✅ "up" "up1" "up12"
```
- `?` takes one at most. With `$` right after it, a second digit breaks the match.

> [!question]- Self-check: does `^v[0-9]?$` match "v"? And "v10"?
> "v" yes, zero digits is fine. "v10" no, the 0 is left over before `$`.

### `\b`: whole words
❌ ✅ · last slip: wrote `(log)`, which also hits "login" and "catalog"

```
\blog\b   ✅ "log 4" "my-log-file"   ❌ "login" "catalog" "log_2"
(log)     ✅ all of them, same as plain log
```
- "Whole word" in the question means `\b` on both sides.
- `( )` only groups. It doesn't limit what's around it.

> [!question]- Self-check: does `\bport\b` match "port_22"? And "airport"?
> Neither. `_` is a word character, so there's no edge after "port", and "airport" has no edge before it.

### `( )`: close every group
🟡 ✅ · last slip: `(root|jackie from ` with no `)`

```bash
grep -E 'for (root|jackie from ' auth.log    # → Unmatched ( or \(
grep -E 'for (root|jackie) from ' auth.log   # → 5 lines
```
- Close the group right after the last option, before the text they share.

> [!question]- Self-check: what's wrong with `^(GET|POST /api`?
> The group never closes. `^(GET|POST) /api` keeps the choice to the method.

## Parked

_Empty._

## Cleared

- `^a|b$` splits the anchors; `^(a|b)$` = the whole line is exactly a or b · cleared 2026-12-30
- "Only the match" needs `grep -o`; without it you get whole lines · cleared 2026-12-29
- "Exactly n" is `{n}`, no comma (`\.\d{2}$` hits "5.00", not "5.0" or "5.000") · cleared 2026-12-28
- Syslog lines: `^date .*text`, then the file; ` +` takes the padding (`^Dec +2 .*Accepted`) · cleared 2026-12-27
- Close every set before its repeat (`[0-9]+`, not `[0-9+`) · cleared 2026-12-27
- `\d` in GNU `grep -E` matches a plain "d"; use `[0-9]` (`^x\d$` hits "xd", not "x7") · cleared 2026-12-26
- `\$` = a real dollar sign; a bare `$` is the line end (`^\$\d+$` hits "$5") · cleared 2026-12-26
- Required parts can't use `?` or `*` (`\.?\d*` lets "12" through; `\.\d{2}` doesn't) · cleared 2026-12-26
- `grep -o` keeps going after a match (`[0-9]{1,2}` on "123" → "12", "3") · cleared 2026-12-24
- `{n,m}` stops at m (`[0-9]{2,3}` on "2077" → "207") · cleared 2026-12-22

## Links

- ⬆ [[Mikoshi/Ripperdoc/Regex/Regex|Regex]]
- [[Mikoshi/Ripperdoc/Regex/Quiz|Quiz]]: the live Review Queue · [[Regex Lessons]]
