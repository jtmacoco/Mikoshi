---
title: L2 Character Sets
source: "[[Regex Lessons]]"
tags: [ripperdoc, regex]
created: 2026-12-05
status: active
level: 2 — Punk
---

## Description

Level 2 lesson. The dot matches *any* character. A set `[…]` matches one character, chosen only from the ones you list.

## Notes

### 1. `[abc]` = one of these

| Pattern | Matches | Doesn't match |
|---|---|---|
| `gr[ae]y` | gray, grey | graey (a set is ONE char) |
| `c[aou]t` | cat, cut, cot, scatter | c.t |

A set always stands for exactly **one** character, however many you put inside it.

### 2. Ranges: `[a-z]`, `[0-9]`

| Set | Means |
|---|---|
| `[a-z]` | one lowercase letter |
| `[A-Z]` | one uppercase letter |
| `[0-9]` | one digit |
| `[a-zA-Z0-9]` | one letter or digit (ranges stack side by side) |

`grep -E '[0-9]' words.txt` → every line with at least one digit: 3.14, 314, test1, v2.0.1…

### 3. `[^abc]` = anything EXCEPT these

A `^` as the **first** thing inside the brackets flips the set.

| Pattern | Matches | Doesn't match |
|---|---|---|
| `c[^a]t` | cut, cot, c.t | cat |
| `[^0-9]` | any one non-digit | |

It still uses up one character: `c[^a]t` does **not** match "ct".

### 4. Inside `[ ]`, most specials go quiet

`[.]` is a literal dot, the same as `\.`. Only `]`, `\`, `^` (at the start) and `-` (between two characters) are special inside brackets.

### Cheat line

`[abc]` = one of · `[a-z]` = range · `[^abc]` = one char that's NOT these · always exactly one char

### Self-check

> [!question]- Does `gr[ae]y` match "graey"?
> No. The set matches one character, so it takes the "a" and then needs "y", but finds "e".

> [!question]- Write a pattern for "c, then any vowel, then t".
> `c[aeiou]t`

> [!question]- Does `c[^a]t` match "ct"?
> No. `[^a]` still needs one character there, just not "a".

> [!question]- What does `[0-9][0-9][0-9]` match?
> Any three digits in a row, like the 314 in "314" or the 010 in a phone number.

### Try it

1. `grep -E 'gr[ae]y' words.txt`
2. `grep -E 'c[^a]t' words.txt`
3. `grep -E '[0-9][0-9][0-9]-[0-9][0-9][0-9][0-9]' contacts.txt`: phone numbers with a dash

## Links

- ⬆ [[Regex Lessons]]
- ⬅ [[L1 Plain Text and the Dot]] · ➡ [[L3 Shortcuts and Anchors]]
