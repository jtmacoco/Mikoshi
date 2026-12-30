---
title: Quiz
source: "[[Mikoshi/Ripperdoc/Regex/Regex|Regex]]"
tags: [ripperdoc, regex, jacked-in]
created: 2026-12-05
---

# Regex Quiz

Adaptive regex practice from zero. Claude follows [[Mikoshi/Ripperdoc/Regex/CLAUDE|CLAUDE.md]] to run sessions and updates this note after each one.
Read the lesson for your level in [[Regex Lessons]], review [[Regex Debrief]], then say **"jack in regex"**.

---

## Current Status

| Field | Value |
|---|---|
| Current level | 5 — Solo |
| Current lesson | [[L5 Groups OR and Boundaries]] |
| Sessions at this level | 3 |
| Streak (≥80%) | 0 |
| Streak (<50%) | 0 |
| ⚡ Preview hits at level | 1 |
| Total sessions | 19 |
| Last session | [[2026-12-30 Regex Quiz]] (56%) |

| Say | Runs |
|---|---|
| "jack in regex" | Full mix at current level |
| "jack in regex <topic>" | That topic only (e.g. "dot", "sets", "anchors", "repeats") |
| "regex lesson" | Walk me through the current lesson before quizzing |

---

## Review Queue

Patterns and concepts I missed. An item clears after 2 ✅ in separate sessions.

| Pattern / Concept | Level | Times missed | ✅ since | Last seen |
|---|---|---|---|---|
| `*` allows zero, on a group too: `^ls( -[a-z])*$` matches a bare "ls" | 4 | 4 | 0 | 2026-12-30 |
| Greedy `.*` runs to the **last** stop character; `[^;]*` stops at the first (`user=[^;]*;`) | 5 | 3 | 0 | 2026-12-30 |
| Lazy `.*?` (`-P`) shortens each match; `-o` prints every match, quotes or brackets in the pattern included | 5 | 2 | 0 | 2026-12-30 |
| ⚡ `\1` = the same text as group 1, right there: `([a-z])\1` is a doubled letter | 6 | 2 | 1 | 2026-12-30 |
| Copies in `(ab)+` must touch: a space ends the match, and `-o` prints each match on its own line | 5 | 1 | 0 | 2026-12-30 |
| `?` = zero or one, never two: `^up[0-9]?$` misses "up12" | 4 | 1 | 0 | 2026-12-30 |
| Whole word = `\b` on both sides: `\blog\b`; `(log)` only groups | 5 | 1 | 1 | 2026-12-30 |
| Close every group: `(root\|jackie)`, or grep stops with "Unmatched (" | 5 | 1 | 1 | 2026-12-30 |

### Parked

Queue overflow. Not quizzed, not cleared. Returns when the queue has room, most-missed first.

| Pattern / Concept | Level | Times missed | ✅ since | Last seen |
|---|---|---|---|---|

---

## Syllabus

Main tool: `grep -E` on the files in `Assets/`. Python `re` joins at Level 6, and the other flavors at Level 7.

### Level 1 — Street Kid · Plain text and the dot
- A regex matches **anywhere** in a line unless anchored (`cat` hits "scatter")
- Plain characters match themselves, and case matters (`cat` ≠ `Cat`), `grep -i`
- `.` = exactly one character of any kind (not zero, not two)
- Escaping: `\.` = a literal dot; knowing which characters are special
- Running it: `grep -E 'pat' file`, why single quotes

### Level 2 — Punk · Character sets
- `[abc]`: one character from the list (`gr[ae]y`)
- Ranges: `[a-z]`, `[A-Z]`, `[0-9]`, stacked `[a-zA-Z0-9]`
- Negated: `[^abc]`, which still uses up one character
- A set is always ONE character (`gr[ae]y` ≠ "graey")
- Specials go quiet inside `[ ]` (`[.]` = literal dot); `-` and `]` placement

### Level 3 — Gonk Slayer · Shortcuts and anchors
- `\d \w \s` and their opposites `\D \W \S`; what `\w` includes (`_`)
- Portability: `\d` doesn't work in GNU `grep -E`; use `[0-9]`, `-P` or `rg`
- `^` start, `$` end, `^…$` = whole line
- The two jobs of `^` (anchor vs `[^…]`)
- Syslog padding (`Dec  1`), blank lines `^$`

### Level 4 — Merc · Repeats
- `?` `*` `+`, `{n}`, `{n,m}`, `{n,}`
- A repeat applies to the ONE thing before it (`ab+` ≠ `(ab)+`)
- `.*` = anything; `[0-9]+` = a number
- Escaping repeat characters: `a\+b`, `\?`, `\*`
- `grep -o` to print only the match; `grep -c` to count
- Combos: versions, phone numbers, IPv4-ish `[0-9]+(\.[0-9]+){3}` (preview of groups)

### Level 5 — Solo · Groups, OR and boundaries
- Groups `( )` to repeat a chunk: `(ab)+`, `(\.[0-9]+){3}`
- Alternation `|`: `cat|dog`, `gr(a|e)y`, and why `^a|b$` needs parentheses
- Word boundaries `\b`: `\bcat\b` vs `cat`
- Greedy `.*` eating too much (`".*"` on a line with two quoted strings)
- Lazy `.*?` (needs `-P`, `rg` or Python), and `[^"]*` as the portable fix

### Level 6 — Netrunner · Capture and replace
- Capture groups and backreferences `\1` (`(\w)\1` = doubled letter)
- `sed -E 's/pat/rep/'`, the `g` flag, `\1` in the replacement, `&`
- Python `re`: `re.search`, `re.findall`, `re.sub`, raw strings `r'…'`
- Named groups `(?P<name>…)`, non-capturing `(?:…)`
- Reformatting: dates `YYYY/MM/DD` → `YYYY-MM-DD`, swapping "Last, First"

### Level 7 — Fixer · Flavors and tools
- BRE vs ERE vs PCRE: why `grep 'a+'` differs from `grep -E 'a+'`, `\( \)` in BRE
- `grep -E/-P/-o/-v/-w/-n`, `rg`, `sed -E`, `awk` matches
- vim search (`/`, `\v` very magic), editor find/replace
- Flags: `i`, `m` (`^`/`$` per line), `s` (dot matches newline), `x` (verbose), `g`
- Python flags: `re.I`, `re.M`, `re.S`, `re.X`

### Level 8 — Legend · Lookarounds and real work
- Lookahead `(?=…)` `(?!…)`, lookbehind `(?<=…)` `(?<!…)`
- Password-style rules with stacked lookaheads
- Parsing logs: extracting IPs, status codes and users from `auth.log`/`access.log`
- Practical validation: dates, IPv4 with ranges, emails (good enough, not RFC)
- Catastrophic backtracking (`(a+)+$`) and how to avoid it
- When not to use regex: HTML, JSON, CSV with quotes (`inventory.csv` row 5)

---

## Session Log

Newest first. Full details live in [[Regex Results]].

| Date | Level | Score | Change | Note |
|---|---|---|---|---|
| [[2026-12-30 Regex Quiz\|2026-12-30]] | 5 | 5 / 9 (56%) | none | Every written pattern right; cleared `^a\|b$`; greedy, `(ab)+` with `-o` and zero copies from `*` slipped when reading |
| [[2026-12-29 Regex Quiz\|2026-12-29]] | 5 | 7 / 9 (78%) | none | Greedy, lazy and `^a\|b$` all fixed; cleared `-o`; `(log)` for a whole word, an unclosed `(`, zero copies from `*` |
| [[2026-12-28 Regex Quiz\|2026-12-28]] | 5 | 6.5 / 9 (72%) | none | First L5 run; groups, OR and `\b` clean, cleared "exactly n"; greedy `.*` skipped, lazy half right |
| [[2026-12-27 Regex Quiz\|2026-12-27]] | 4 | 7.5 / 9 (83%) | ⬆️ to 5 | Cleared syslog and closing sets; bare "x" from `*` and a missing `-o` slipped |
| [[2026-12-26 Regex Quiz\|2026-12-26]] | 4 | 8.5 / 9 (94%) | none | Syslog right at last; cleared `\d`, `\$` and required parts; `{2,}` for "exactly 2" |
| [[2026-12-24 Regex Quiz\|2026-12-24]] | 4 | 7 / 9 (78%) | none | Cleared `-o` leftovers; `\d` and `\$` right; syslog missing `.*` and file, `{1,2}` for "exactly 2" |
| [[2026-12-22 Regex Quiz\|2026-12-22]] | 4 | 6.5 / 9 (72%) | none | Cleared `*`, `-o` and `{n,m}`; `\$` unescaped, `\d` = "d" again, syslog command incomplete |
| [[2026-12-21 Regex Quiz\|2026-12-21]] | 4 | 7 / 9 (78%) | none | `*` fixed; cleared both `$` items; `-o` leftover and `\d` = "d" slipped; skipped syslog |
| [[2026-12-20 Regex Quiz\|2026-12-20]] | 4 | 6.5 / 9 (72%) | none | First L4 run; `?` `+` clean, `*` and `-o` missed; syslog padding nearly there |
| [[2026-12-19 Regex Quiz\|2026-12-19]] | 3 | 7.5 / 9 (83%) | ⬆️ to 4 | Cleared `+`, `\w`, `\S`; syslog single space a 5th time |
| [[2026-12-18 Regex Quiz\|2026-12-18]] | 3 | 7.5 / 9 (83%) | none | Cleared 3 anchor/shortcut items; syslog single space again |
| [[2026-12-13 Regex Quiz\|2026-12-13]] | 3 | 7 / 9 (78%) | none | Anchors clicked; `\S` read backwards, `+` still on the wrong char |
| [[2026-12-12 Regex Quiz\|2026-12-12]] | 3 | 6.5 / 9 (72%) | none | Shortcuts 3/3; still dropping or misplacing `$` |
| [[2026-12-10 Regex Quiz\|2026-12-10]] | 3 | 4.5 / 9 (50%) | none | First L3 run; didn't know `\d`, left `$` off "exactly" patterns |
| [[2026-12-09 Regex Quiz\|2026-12-09]] | 2 | 8 / 9 (89%) | ⬆️ to 3 | Cleared 3 review items; used `[a-z0-9]` where `[^i]` was needed |
| [[2026-12-08 Regex Quiz\|2026-12-08]] | 2 | 8.5 / 9 (94%) | none | Sets clicked first try; `[1-9]` left out 0 |
| [[2026-12-07 Regex Quiz\|2026-12-07]] | 1 | 8 / 9 (89%) | ⬆️ to 2 | `.` with digits fixed; missed space in "m p" and "area" |
| [[2026-12-06 Regex Quiz\|2026-12-06]] | 1 | 7.5 / 9 (83%) | none | Match-anywhere clicked; `.` in numbers still shaky |
| [[2026-12-05 Regex Quiz\|2026-12-05]] | 1 | 4.5 / 9 (50%) | none | Escaping solid; keeps missing matches inside longer strings |
