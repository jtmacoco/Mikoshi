---
title: L5 Groups OR and Boundaries
source: "[[Regex Lessons]]"
tags: [ripperdoc, regex]
created: 2026-12-27
status: active
level: 5 — Solo
---

## Description

Level 5 lesson. Groups `( )` let you repeat or choose between whole chunks, `\b` finds whole words, and you learn to stop `.*` from eating too much.

## Notes

### 1. Groups repeat a chunk

A repeat applies to the one thing before it. Parentheses turn a chunk into one thing.

| Pattern | Matches | Not |
|---|---|---|
| `^ab+$` | ab, abb | abab |
| `^(ab)+$` | ab, abab | abb, aab |
| `[0-9]+(\.[0-9]+){3}` | 192.0.2.10 | 3.14 |

### 2. OR with a pipe

| Pattern | Matches | Not |
|---|---|---|
| `^gr(a\|e)y$` | gray, grey | graey |
| `^(re\|un)do$` | redo, undo | do, reundo |
| `^cat\|cot$` | cat, catnip, cot, apricot | scatter |
| `^(cat\|cot)$` | cat, cot | catnip, apricot |

`|` splits the **whole** pattern, so `^cat|cot$` means "starts with cat" OR "ends with cot". Parentheses keep the choice inside.

### 3. Word boundaries

`\b` is the edge between a word character (`\w`: letter, digit, `_`) and anything else. It takes up no character itself.

| Line | `cat` | `\bcat\b` |
|---|---|---|
| "the cat sat" | ✅ | ✅ |
| "cat-1" | ✅ | ✅ (`-` isn't a word character) |
| "cat_1" | ✅ | ❌ (`_` is one) |
| "scatter" | ✅ | ❌ |

### 4. Greedy, lazy and the portable fix

Repeats are greedy: they take as much as they can. On the text `say "hi" and "bye"`:

| Pattern | Tool | Prints |
|---|---|---|
| `".*"` | `grep -Eo` | `"hi" and "bye"` (one match) |
| `".*?"` | `grep -Po` | `"hi"`, `"bye"` |
| `"[^"]*"` | `grep -Eo` | `"hi"`, `"bye"` |

- `.*?` is lazy: it takes as little as it can. It works in `grep -P`, `rg` and Python, **not** in GNU `grep -E`.
- `"[^"]*"` means a quote, anything that isn't a quote, a quote. It works everywhere.

### Cheat line

`( )` one chunk · `a|b` either one · `^(a|b)$` keep the OR inside · `\b` word edge · `.*` greedy · `.*?` lazy · `[^"]*` works anywhere

### Self-check

> [!question]- Does `^(ha)+$` match "haa"?
> No. The group repeats "ha" as a whole, so it takes "ha" or "haha". `^ha+$` matches "haa".

> [!question]- What's wrong with `^yes|no$` for lines that are exactly "yes" or "no"?
> It also hits "yesterday" and "casino". Use `^(yes|no)$`.

> [!question]- Does `\bport\b` match "port_22"? And "port 22"?
> "port_22" no, because `_` is a word character. "port 22" yes.

> [!question]- `grep -Eo '<.*>'` on "<a><b>" prints one match. How do you get two?
> `grep -Eo '<[^>]*>'` prints "<a>" and "<b>". With `-P`, `<.*?>` works too.

### Try it

Run these from `Assets/`:

1. `grep -E 'TODO|FIXME' snippet.c`: 3 lines
2. `grep -Eo '[0-9]+(\.[0-9]+){3}' auth.log | sort -u`: every IP, shorter than the Level 4 version
3. `grep -Ec '(Failed|Accepted) password' auth.log`: 9
4. `grep -Eo '"[^"]*"' snippet.c`: every quoted string

## Links

- ⬆ [[Regex Lessons]]
- ⬅ [[L4 Repeats]]
