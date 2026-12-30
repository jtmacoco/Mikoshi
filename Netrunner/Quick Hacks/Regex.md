---
title: Regex
source: "[[Quick Hacks]]"
tags: [netrunner, regex]
created: 2026-12-07
stack: grep -E
status: reference
---

## Problem / Goal

Regex patterns I actually use, collected from [[Mikoshi/Ripperdoc/Regex/Regex|Regex]] practice once they clear the review queue.

## Approach

| Want | Pattern | Not | Why |
|---|---|---|---|
| A literal dot | `file\.txt` | `file.txt` | A bare `.` is any char, so it also hits "fileXtxt" |
| Any one char | `c.t` | `c*t` | `*` isn't a glob. It repeats the char before it, so `c*t` hits any line with a t |
| Exactly one char, any kind | `3.14` | `3.*14` | `.` fills one slot, so it also hits "3x14" but never "314" |
| One digit | `id[0-9]` | `id[1-9]` | Ranges include both ends, and digits start at 0 |
| Any one char except x | `c[^o]t` | `c[a-z0-9]t` | A positive list misses spaces and punctuation, and may still let the banned char in |
| Ignore case | `grep -Ei 'run'` | `grep -E '[Rr][Uu][Nn]'` | Shorter. Only case is ignored, so "Ruin" still fails |
| Whole line is exactly X | `^port[0-9]$` | `port[0-9]` | `^`/`$` are line edges. Unanchored hits "port12" and "myport3" |
| One digit, any tool | `[0-9]` | `\d` in GNU `grep -E` | GNU `grep -E` reads `\d` as a plain "d". `\d` works in `-P`, `rg` and Python |
| A letter, digit or `_` | `a\wb` | `a.b` | `\w` skips spaces and punctuation; `.` lets "a-b" and "a b" through |
| Any non-space char | `x\Sy` | `x.y` | `\S` rejects whitespace; `.` also hits "x y" |
| One or more of a char | `^ha+$` | `ha+` to mean "haha" | `+` repeats only the char before it: "haaa". Use `(ha)+` for "haha" |
| Zero or more of a char | `^go*l$` | `go*l` to mean "g, anything, l" | `*` repeats only the char before it, and zero counts: "gl", "goool", not "goal". Anything = `.*` |
| Only the matching text | `grep -Eo '[0-9]+'` | `grep -E '[0-9]+'` | `-o` prints just the match, one per line: "42" from "b42". Without it you get the whole line |
| Every match on a line | `grep -Eo '[0-9]{2}'` | expecting one match per word | `-o` carries on where it stopped: "56789" gives "56", "78". A leftover prints only if it fits the pattern |
| 2 to 3 of something | `[0-9]{2,3}` | `[0-9]{2,3}` to mean "only 2–3 digits" | It stops at 3, so "2077" still hits as "207". Add `^…$` to limit the whole line |
| Exactly n of something | `^[0-9]+\.[0-9]{2}$` | `{2,}` or `{1,2}` | A comma makes it a range: `{2,}` lets "5.000" in, `{1,2}` lets "5.0" in |
| One char from a short list | `^[1-37]$` | `[0-59]` to mean "0 to 59" | A set is always one char: here 1–3 or 7. For 00–59 use `[0-5][0-9]` |
| Line ends with X | `\.log$` | `\.log` | Without `$` it also hits "app.log.bak". Ends with = `$` only. `$` sits after the last char, so a trailing space blocks it: `ok$` misses "ok " |
| A literal dollar sign | `^\$[0-9]+$` | `^$[0-9]+$` | A bare `$` is the line end, so nothing can come after it. `\$` is the character: "$5" |
| A part that must be there | `^[0-9]+\.[0-9]{2}$` | `^[0-9]+\.?[0-9]*$` | `?` and `*` allow zero, so "12" and "12.5" get through. Use no repeat, `+` or `{n}` |
| A syslog day | `^Dec +1 ` | `Dec 1` | Syslog pads one-digit days (`Dec  1`). ` +` takes any padding, `^` anchors to the line start, and the trailing space stops "Dec 12" |
| Syslog lines from a day with some text | `^Dec +2 .*Accepted` | `^Dec +2 Accepted` | The time, host and process sit between the day and the text. `.*` jumps over them |
| Whole line is exactly A or B | `^(GET\|POST)$` | `^GET\|POST$` | Without the group, each anchor belongs to one side: starts with GET or ends with POST, so "GETS" and "REPOST" get in |

## Code / Snippets

```bash
grep -E 'file\.txt' words.txt   # file.txt, file.txt.bak, myfile.txt
grep -E 'file.txt'  words.txt   # also fileXtxt, file_txt
grep -E 'c.t'       words.txt   # cat, cut, cot, c.t, scatter (not ct, coat)
grep -E '3.14'      words.txt   # 3.14, 3x14 (not 314)
```

## Notes

- `.` really is any char: digits, punctuation and spaces count.
- No anchors means match anywhere: `cat` hits "scatter", `a.e` hits "area". Slide the pattern along every position.
- Always single-quote patterns so the shell leaves `\` and `*` alone.

## Links

- ⬆ [[Quick Hacks]]
- [[Mikoshi/Ripperdoc/Regex/Regex|Regex practice]]
