---
title: Git Debrief
source: "[[Mikoshi/Ripperdoc/Git/Git|Git]]"
tags: [ripperdoc, git, jacked-in]
created: 2026-11-21
status: active
---

## Description

Pre-quiz review built from the [[Mikoshi/Ripperdoc/Git/Quiz#Review Queue|Review Queue]]. Read it before jacking in. Most-missed first. Open each self-check and answer it in your head before you peek.

Built from: [[2026-11-20 Git Quiz]] · [[2026-11-21 Git Quiz]] · [[2026-11-23 Git Quiz]] · [[2026-11-24 Git Quiz]] · [[2026-11-25 Git Quiz]] · [[2026-11-26 Git Quiz]] · [[2026-11-27 Git Quiz]] · [[2026-11-28 Git Quiz]] · [[2026-11-30 Git Quiz]] · [[2026-12-01 Git Quiz]] · [[2026-12-02 Git Quiz]]

## Notes

### 📐 The diff family (missed most, 1 of 2 to clear)

Missed: `diff` vs `--staged` 11-20 ❌ · 11-21 🟡 · 11-23 🟡 · 11-25 🟡 · ✅ 11-26 · 11-27 🟡 (`--staged` → 4→9, ran past the staged 6) · 11-28 🟡 (pairs right, output wrong: gave one value each) · 11-30 🟡 (gave `diff HEAD`'s output for `--staged`) · 12-01 🟡 (`--staged` → 10→40 again; `diff` part ✅) · ✅ 12-02

Each command compares **two neighbours in the chain**:

```
HEAD (last commit) ──── staging (index) ──── working tree (your files)
        └── diff --staged ──┘    └────── diff ───────┘
        └────────────────── diff HEAD ───────────────┘
```

| Command             | Compares               | Answers                                      |
| ------------------- | ---------------------- | -------------------------------------------- |
| `git diff`          | index → working tree   | "What have I edited but not staged?"         |
| `git diff --staged` | HEAD → index           | "What will `commit` record?"                 |
| `git diff HEAD`     | HEAD → working tree    | "Everything I changed since the last commit" |
| `git show`          | a commit vs its parent | "What did that commit change?"               |

Memory trick: plain `diff` = the right-hand gap, `--staged` = the left-hand gap, `HEAD` = both. "`diff` = what's still on my desk."

Same split as `status -s`: left column = `--staged`, right column = `diff`.

The 11-27 slip: `--staged` **stops at the staging area**. Unstaged edits never show up in it. If you see the newest value in your answer for `--staged`, check whether it was ever `git add`-ed.

The 11-28 slip: a diff shows the **change between** two areas, not one area's value. If both areas match, it prints nothing.

The 11-30 slip: with several files, ask of each edit "was it `git add`-ed?" If not, it's in `diff` and never in `--staged`.

The 12-01 slip: same as 11-27. Before you answer `--staged`, name the **last value you `add`-ed**. That's the right-hand end. Everything after it belongs to `diff`.

> [!question]- Self-check: clean tree. `a.c` 1→2, `git add a.c`, then 2→3. `b.c` 7→8, not added. What does each diff show?
> `git diff` → `a.c` 2→3, `b.c` 7→8 · `git diff --staged` → `a.c` 1→2 only

> [!question]- Self-check: HEAD has `5`. You write `30`, `git add`, and stop. What does each diff show?
> `git diff` → nothing (index and working tree are both 30) · `git diff --staged` → 5→30

> [!question]- Self-check: HEAD has `a`. You write `b`, `git add`, write `c`, `git add`, write `d`. What does `git diff --staged` show?
> a→c. The last thing staged was `c`. `d` is only in the working tree.

### 🔁 `log` vs `show` vs `HEAD~N`

The 12-02 slip: right commit (`HEAD~2`), but `log` and `show` were swapped both ways again. With the command already given (Q8 `git log -3` → `git show HEAD~3`) you got it. Writing it from scratch, they get swapped. **log = list** (both L). **show = open one.**

#### `git show HEAD~N`
Missed: 11-24 ❌ (used `diff HEAD~1`) · ✅ 11-25 · 11-26 🟡 (wrote `git show -n 1`, which is HEAD) · ✅ 11-27 · 11-28 🟡 (wrote `git show -n 3`) · 11-30 🟡 (right commit, wrote `diff HEAD~4`) · 12-01 ❌ (wrote `log HEAD~3`: wrong command, off by one) · 12-02 ❌ (wrote `log HEAD~2`; ✅ on the fix-it in the same session)

```bash
git show HEAD~1          # message + diff of the commit one before HEAD
git show HEAD~1 --stat   # just the files it touched
git diff HEAD~1          # HEAD~1 → working tree (≠ one commit!)
git log HEAD~1           # list starting at HEAD~1 and going back (≠ one commit!)
```
Count from 0: `HEAD` is the newest, so the 3rd line in `log --oneline` is `HEAD~2`. You **pick** the commit with `HEAD~N` or a hash. `-n` only limits *how many*: `show -n 1` is just HEAD, and `show -n 3` is the latest three.

> [!question]- Self-check: open the commit two before the latest one.
> `git show HEAD~2`

> [!question]- Self-check: what's wrong with `git log HEAD~2` for "show me that commit's patch"?
> It lists HEAD~2 and everything older, with no patch. Use `git show HEAD~2`.

#### `git log --oneline -n N`
Missed: 11-20 🟡 · ✅ 11-23 · 11-26 🟡 (used `git show --oneline -n 2`) · ✅ 11-27 · 11-30 🟡 (left out `--oneline`) · 12-01 ❌ (wrote `show --oneline -n 3`: subject + full patch per commit) · 12-02 ❌ (wrote `show --oneline -n 2` again)

```bash
git log --oneline -n 5    # last 5, one line each
git log --oneline -5      # same
```
`log` = **list** commits (walks history). `show` = **open** one commit (message + diff). `show --oneline` still dumps the full patch after each line.

> [!question]- Self-check: list the last 3 commits, one line each.
> `git log --oneline -3`

### 📋 Status

#### `git status -s` after a commit
Missed: 11-30 🟡 (still listed the committed files) · ✅ 12-01 · 12-02 🟡 (left out the commit, gave the post-`add` `A ` lines)

```
before commit:  M  hud.c   A  hud.h   (plus ` M ice.c`)
after commit:    M ice.c
```
`status` only lists differences. Committed files match HEAD, so they disappear. Files never added stay `??`. Don't forget them.

> [!question]- Self-check: `M  a.c`, ` M b.c`, `?? c.c`. You run `git commit -m "x"`. What does `git status -s` show?
> ` M b.c` and `?? c.c`

> [!question]- Self-check: fresh `git init`. `git add x.c y.c`, `git commit -m "m"`. `z.md` was never added. What does `status -s` show?
> `?? z.md` only

#### `git status -s` on new files
Missed: 11-25 ❌ · ✅ 11-26 · 11-30 🟡 (wrote `MM` for a new file) · ✅ 12-02 (1 of 2 to clear)

```
A  a.txt   new file, staged (never committed, so it's A, not M)
AM a.txt   new file, staged, then edited again
?? b.txt   never `git add`-ed, so it's untracked
```
Not in HEAD = `A` on the left. `M` on the left needs an older version in HEAD.

> [!question]- Self-check: fresh repo. `echo x > n.c`, `git add n.c`, `echo y >> n.c`, `touch m.c`. What does `git status -s` show?
> `AM n.c` and `?? m.c`

### 🗑️ `git rm --cached`

Missed: 11-28 🟡 (missed the staged deletion) · ✅ 11-30 · 12-02 🟡 (command ✅, but wrote ` D`; it's `D `)

```
D  keys.txt   deletion staged (in HEAD, not in index) ← LEFT column
?? keys.txt   still on disk, now untracked (gone if .gitignore covers it)
```
`--cached` = act on the **index**, so the `D` goes in the **index column (left)**. ` D` (right) is a shell `rm` you haven't staged.

> [!question]- Self-check: after `git rm --cached a.env`, is it on disk, and what does `status -s` show? What if `a.env` is in `.gitignore`?
> Yes, it's on disk. `D  a.env` and `?? a.env`. If it's ignored, only `D  a.env`.

### ➕ `git add -A` vs `git add .` (1 of 2 to clear)

Missed: 11-21 ❌ (scope) · ✅ 11-23 · ✅ 11-26 (cleared) · 12-01 🟡 (back after clearing: thought `-A` misses new files) · ✅ 12-02

```bash
git add -A   # whole repo: new + edited + deleted
git add .    # current dir and below: new + edited + deleted
git add -u   # tracked only: edited + deleted, NEVER new files
```
Both `-A` and `.` take new files. The only difference is scope, so from the repo root they do the same thing. The commands that skip new files are `-u` and `commit -a`.

> [!question]- Self-check: from the repo root, `a.c` edited, `b.c` new, `c.c` deleted. What does `git add .` stage? `git add -u`?
> `.` → all three · `-u` → `a.c` and `c.c` only

### 🙈 `.gitignore`: `*` doesn't cross `/`

Missed: 12-02 🟡 (thought `docs/*.pdf` matches `docs/old/spec.pdf`)

```gitignore
docs/*.pdf      # docs/a.pdf only, NOT docs/old/b.pdf
docs/**/*.pdf   # any depth under docs/
*.pdf           # no slash → any depth, anywhere
```
A pattern with a slash in it is tied to that path. `*` matches anything except `/`. `**` crosses folders.

> [!question]- Self-check: does `logs/*.txt` ignore `logs/2026/run.txt`? How do you catch it?
> No. Use `logs/**/*.txt`, or just `logs/` to ignore the whole folder.

### 🅿️ Parked

_Empty._

### ✅ Cleared

- `git branch -d` vs `-D`: `-d` deletes merged, refuses unmerged; `-D` forces (✅ 12-01, 12-02)
- `git config --global core.editor <cmd>` (✅ 12-01, 12-02)
- `.gitignore` negation: `!file` after the pattern it overrides (✅ 12-01, 12-02)
- `git config --global user.name/user.email "value"`: quote it (✅ 11-26, 12-02)
- `git init`: make this folder a repo; `clone` copies one (✅ 11-30, 12-02)
- `git add <file>`: stage only what you name (✅ 11-30, 12-02)
- `git commit -a`: tracked edits + deletions, never new files (✅ 11-30, 12-02)
- `git <cmd> -h`: quick flag summary; `--help` = full man page (✅ 11-30, 12-01)
- `git status -s` ` M`: tracked, edited, not staged (✅ 11-30, 12-01)
- `git status -s` deletions: ` D` = shell `rm` (unstaged), `D ` = `git rm` (staged) (✅ 11-28, 11-30)

## Links

- ⬆ [[Mikoshi/Ripperdoc/Git/Git|Git]]
- [[Mikoshi/Ripperdoc/Git/Quiz|Quiz]]: the live Review Queue
