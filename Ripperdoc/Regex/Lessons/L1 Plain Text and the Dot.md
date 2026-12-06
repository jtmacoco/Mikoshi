---
title: L1 Plain Text and the Dot
source: "[[Regex Lessons]]"
tags: [ripperdoc, regex]
created: 2026-12-05
status: active
level: 1 — Street Kid
---

## Description

Level 1 lesson. A regex is a pattern that grep (or Python, sed, vim…) slides along each line looking for a match. This level covers three things: plain text, the dot `.`, and escaping with `\`.

## Notes

### Setup

Run every example from the practice folder. Always wrap the pattern in **single quotes** so the shell leaves it alone.

```bash
cd ~/vaults/Mikoshi/Mikoshi/Ripperdoc/Regex/Assets
grep -E 'pattern' words.txt
```

grep prints every line that contains a match **anywhere** in it.

### 1. Plain text matches itself

| Pattern | Matches in `words.txt` | Why |
|---|---|---|
| `cat` | cat, scatter | "scatter" contains c-a-t |
| `Cat` | Cat | Case matters: `cat` ≠ `Cat` |

`grep -i` makes the search ignore case: `grep -Ei 'cat'` also finds Cat and CAT.

### 2. The dot `.` = any ONE character

| Pattern | Matches | Doesn't match |
|---|---|---|
| `c.t` | cat, cut, cot, c.t, scatter | ct (nothing between), coat (two between) |

- Exactly one character. Not zero, not two.
- Any character: a letter, a digit, a space, even a literal `.`

### 3. Escaping: `\.` = a real dot

Some characters have special jobs. To mean the character itself, put `\` in front.

| Pattern | Matches | Why |
|---|---|---|
| `file.txt` | file.txt, fileXtxt, file_txt, file.txt.bak, myfile.txt | `.` is "any char" |
| `file\.txt` | file.txt, file.txt.bak, myfile.txt | `\.` is only a dot |

Special characters you'll meet later: `. * + ? ^ $ [ ] ( ) { } | \`. For now just know that `.` is special.

### Cheat line

`abc` = that text · `.` = any one char · `\.` = a literal dot · `-i` = ignore case

### Self-check

> [!question]- Does `c.t` match "ct"?
> No. `.` needs exactly one character between c and t.

> [!question]- Does `c.t` match "coat"?
> No. There are two characters between c and t. It does match "scatter" because "cat" sits inside it.

> [!question]- Write a pattern that matches "3.14" but not "3x14".
> `3\.14`. The plain `3.14` would match both.

> [!question]- Why does `cat` match "scatter"?
> grep looks for the pattern anywhere in the line. Level 3 shows how to pin it to the start or end.

### Try it

1. `grep -E 'c.t' words.txt`: see coat and ct missing
2. `grep -E 'file\.txt' words.txt` vs `grep -E 'file.txt' words.txt`
3. `grep -E 'Failed' auth.log`: plain text on a real log

## Links

- ⬆ [[Regex Lessons]]
- ➡ [[L2 Character Sets]]
