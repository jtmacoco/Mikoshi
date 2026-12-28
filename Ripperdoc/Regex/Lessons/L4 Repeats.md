---
title: L4 Repeats
source: "[[Regex Lessons]]"
tags: [ripperdoc, regex]
created: 2026-12-05
status: active
level: 4 — Merc
---

## Description

Level 4 lesson. Repeats (quantifiers) say how many times the thing **right before them** can appear. With them you stop writing `[0-9][0-9][0-9]`.

## Notes

### 1. The four repeats

| Repeat | How many | Example | Matches |
|---|---|---|---|
| `?` | 0 or 1 (optional) | `colou?r` | color, colour |
| `*` | 0 or more | `^a*b$` | b, ab, aab |
| `+` | 1 or more | `^ab+$` | ab, abbb (not a) |
| `{n}` | exactly n | `\d{3}` | 314 |
| `{n,m}` | n to m | `\d{2,4}` | 2–4 digits |
| `{n,}` | n or more | `\d{2,}` | 2+ digits |

### 2. It only repeats the ONE thing before it

| Pattern | Means |
|---|---|
| `ab+` | a, then one or more b → ab, abbb |
| `[0-9]+` | one or more digits → 4, 42, 2077 |
| `.*` | anything, any length, even empty |

To repeat a whole chunk like `ab` you need a group `(ab)+`. That's Level 5.

### 3. Escaping a repeat

`+ * ? {` are special. For the character itself, escape it: `a\+b` matches the text "a+b".

### 4. Classic combos

| Pattern | Matches |
|---|---|
| `^test[0-9]+$` | test1, test42 (not test, not 1test) |
| `[0-9]+\.[0-9]+` | 3.14, 2.0 |
| `\d{3}-\d{4}` | 010-2077 |
| `^.*$` | any whole line |

### Cheat line

`?` 0–1 · `*` 0+ · `+` 1+ · `{n}` exactly n · `{n,m}` range · applies to the one thing before it

### Self-check

> [!question]- Does `colou?r` match "colouur"?
> No. `?` allows at most one "u". `colou*r` would match it.

> [!question]- Difference between `^a*b$` and `^a+b$` on "b"?
> `a*` allows zero a's, so it matches "b". `a+` needs at least one, so it doesn't.

> [!question]- Write a pattern for lines that are "v", then digits, a dot, digits, a dot, digits (like v2.0.1).
> `^v[0-9]+\.[0-9]+\.[0-9]+$`

> [!question]- Write a pattern that matches "a+b" literally.
> `a\+b`. Without the backslash, `a+b` means "one or more a, then b".

### Try it

1. `grep -E 'colou?r' words.txt`
2. `grep -Eo '[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+' auth.log | sort -u`: every IP (`-o` prints only the match)
3. `grep -E 'id=[0-9]+' access.log`

## Links

- ⬆ [[Regex Lessons]]
- ⬅ [[L3 Shortcuts and Anchors]] · ➡ [[L5 Groups OR and Boundaries]]
