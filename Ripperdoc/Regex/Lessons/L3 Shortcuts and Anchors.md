---
title: L3 Shortcuts and Anchors
source: "[[Regex Lessons]]"
tags: [ripperdoc, regex]
created: 2026-12-05
status: active
level: 3 — Gonk Slayer
---

## Description

Level 3 lesson. Shortcuts are short names for common sets. Anchors pin a match to the start or end of a line, so `cat` stops matching inside "scatter".

## Notes

### 1. Shortcuts

| Shortcut | Same as | Opposite |
|---|---|---|
| `\d` | `[0-9]` (digit) | `\D` = not a digit |
| `\w` | `[a-zA-Z0-9_]` (word char, which includes `_`) | `\W` |
| `\s` | space, tab, newline (whitespace) | `\S` |

Like a set, each one matches **one** character.

> [!warning] Tool gotcha
> On your machine `grep` is ugrep, which accepts `\d` with `-E`. Plain GNU grep (most servers) does **not**: there `\d` means a plain letter "d" (newer versions warn "stray \"). Use `[0-9]`, `grep -P` or `rg` when you're on another box. `\w` and `\s` work in both.

### 2. Anchors: `^` start, `$` end

Anchors match a **position**, not a character.

| Pattern | Matches in `words.txt` | Why |
|---|---|---|
| `^test` | test1, test42, test | line starts with "test" |
| `test$` | test, 1test | line ends with "test" |
| `^test$` | test | the whole line is exactly "test" |
| `^[0-9]` | 3.14, 314, 3x14, 1test | first char is a digit |

`^…$` around a pattern means "the whole line must be this". Use it whenever you're checking that something is *exactly* a format.

### 3. Two jobs for `^`

| Where | Meaning |
|---|---|
| `^abc` (outside brackets) | start of line |
| `[^abc]` (first inside brackets) | NOT these |

### Cheat line

`\d` digit · `\w` word char · `\s` space · capital = opposite · `^` start · `$` end · `^…$` = whole line

### Self-check

> [!question]- Does `^test$` match "test1"?
> No. After "test", `$` requires the end of the line, but "1" is there.

> [!question]- Write a pattern for lines that are exactly "test" plus one digit.
> `^test\d$` (or `^test[0-9]$`). It matches test1 but not test42.

> [!question]- Does `\w` match "_"? Does it match "."?
> Yes to `_`, no to `.`. `\w` is letters, digits and underscore.

> [!question]- Write a pattern that matches "hello world" but not "helloworld".
> `hello\sworld`. One whitespace character is required between the words.

### Try it

1. `grep -E '^test' words.txt` vs `grep -E 'test$' words.txt`
2. `grep -E '^Dec  1' auth.log`: two spaces, because syslog pads single-digit days
3. `grep -E '^#' snippet.c`: preprocessor lines only

## Links

- ⬆ [[Regex Lessons]]
- ⬅ [[L2 Character Sets]] · ➡ [[L4 Repeats]]
