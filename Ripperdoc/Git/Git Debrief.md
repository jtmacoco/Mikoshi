---
title: Git Debrief
source: "[[Mikoshi/Ripperdoc/Git/Git|Git]]"
tags: [ripperdoc, git, jacked-in]
created: 2026-11-21
status: active
---

## Description

Pre-quiz review built from the [[Mikoshi/Ripperdoc/Git/Quiz#Review Queue|Review Queue]]. Read it before jacking in. Most-missed first. Open each self-check and answer it in your head before you peek.

Built from: [[2026-11-20 Git Quiz]] · [[2026-11-21 Git Quiz]] · [[2026-11-23 Git Quiz]] · [[2026-11-24 Git Quiz]] · [[2026-11-25 Git Quiz]] · [[2026-11-26 Git Quiz]] · [[2026-11-27 Git Quiz]] · [[2026-11-28 Git Quiz]] · [[2026-11-30 Git Quiz]] · [[2026-12-01 Git Quiz]] · [[2026-12-02 Git Quiz]] · [[2026-12-03 Git Quiz]]

## Notes

### 🔁 `log` vs `show` vs `HEAD~N` (missed most, 1 of 2 to clear)

The 12-03 win: wrote both from scratch in one question, with no swap. Do it once more to clear.

The 12-02 slip: right commit (`HEAD~2`), but `log` and `show` were swapped both ways again. With the command already given (Q8 `git log -3` → `git show HEAD~3`) you got it. Writing it from scratch, they get swapped. **log = list** (both L). **show = open one.**

#### `git show HEAD~N`
Missed: 11-24 ❌ (used `diff HEAD~1`) · ✅ 11-25 · 11-26 🟡 (wrote `git show -n 1`, which is HEAD) · ✅ 11-27 · 11-28 🟡 (wrote `git show -n 3`) · 11-30 🟡 (right commit, wrote `diff HEAD~4`) · 12-01 ❌ (wrote `log HEAD~3`: wrong command, off by one) · 12-02 ❌ (wrote `log HEAD~2`; ✅ on the fix-it in the same session) · ✅ 12-03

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
Missed: 11-20 🟡 · ✅ 11-23 · 11-26 🟡 (used `git show --oneline -n 2`) · ✅ 11-27 · 11-30 🟡 (left out `--oneline`) · 12-01 ❌ (wrote `show --oneline -n 3`: subject + full patch per commit) · 12-02 ❌ (wrote `show --oneline -n 2` again) · ✅ 12-03

```bash
git log --oneline -n 5    # last 5, one line each
git log --oneline -5      # same
```
`log` = **list** commits (walks history). `show` = **open** one commit (message + diff). `show --oneline` still dumps the full patch after each line.

> [!question]- Self-check: list the last 3 commits, one line each.
> `git log --oneline -3`

### 📋 Status

#### `git status -s` after a commit
Missed: 11-30 🟡 (still listed the committed files) · ✅ 12-01 · 12-02 🟡 (left out the commit, gave the post-`add` `A ` lines) · ✅ 12-03 (1 of 2 to clear)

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

Missed: 11-28 🟡 (missed the staged deletion) · ✅ 11-30 · 12-02 🟡 (command ✅, but wrote ` D`; it's `D `) · ✅ 12-03 (1 of 2 to clear)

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

Missed: 12-02 🟡 (thought `docs/*.pdf` matches `docs/old/spec.pdf`) · 12-03 🟡 (got "not recursive" right, didn't give `logs/**/*.txt`)

```gitignore
docs/*.pdf      # docs/a.pdf only, NOT docs/old/b.pdf
docs/**/*.pdf   # any depth under docs/
*.pdf           # no slash → any depth, anywhere
```
A pattern with a slash in it is tied to that path. `*` matches anything except `/`. `**` crosses folders.

> [!question]- Self-check: does `logs/*.txt` ignore `logs/2026/run.txt`? How do you catch it?
> No. Use `logs/**/*.txt`, or just `logs/` to ignore the whole folder.

#### Anchoring: a slash at the start or middle ties the pattern to the folder
Missed: 12-03 🟡 (thought `logs/*.txt` matches `src/logs/boot.txt`)

```gitignore
logs/*.txt    # slash in middle → only <gitignore dir>/logs/, NOT src/logs/
/build/       # leading slash → root only
build/        # trailing slash only → any build/ folder, any depth
*.txt         # no slash → anywhere
```
Ask "is there a `/` before the end?" If yes, it's anchored. Prefix it with `**/` to match anywhere: `**/logs/*.txt`.

> [!question]- Self-check: root `.gitignore` has `cache/*.tmp`. Is `app/cache/a.tmp` ignored? What pattern catches it?
> No, it's anchored to the root. Use `**/cache/*.tmp`.

### 🚚 `git mv` in `status -s`

Missed: 12-03 🟡 (commands ✅, wrote `MM scanner.c`)

```
R  radar.c -> scanner.c   # staged rename, left column
D  legacy.c               # git rm: staged deletion, gone from disk
```
`git mv` stages the rename in one step, so it's `R ` (left). `MM` needs edits both staged and unstaged, and a pure rename has none.

> [!question]- Self-check: `git mv a.c b.c`, then you edit `b.c` without staging. What does `status -s` show?
> `RM a.c -> b.c`: staged rename, unstaged edit.

### 🌿 `git switch -c` (L2 preview)

Missed: 12-03 🟡 (gave `checkout -b`, didn't know the modern form)

```bash
git switch -c netwatch-fix     # create + switch (modern)
git checkout -b netwatch-fix   # same, older
git switch -                   # back to previous branch
```
`switch` = branches, `restore` = files. Together they replace the overloaded `checkout`.

> [!question]- Self-check: create `hotfix` and move onto it, modern form.
> `git switch -c hotfix`

### 🅿️ Parked

_Empty._

### ✅ Cleared

- `git diff` vs `--staged`: `diff` = index → working tree, `--staged` = HEAD → index (✅ 12-02, 12-03)
- `git diff --staged`: stops at the last thing you `add`-ed (✅ 12-02, 12-03)
- `git branch -d` vs `-D`: `-d` deletes merged, refuses unmerged; `-D` forces (✅ 12-01, 12-02)
- `git config --global core.editor <cmd>` (✅ 12-01, 12-02)
- `.gitignore` negation: `!file` after the pattern it overrides (✅ 12-01, 12-02)
- `git config --global user.name/user.email "value"`: quote it (✅ 11-26, 12-02)
- `git init`: make this folder a repo; `clone` copies one (✅ 11-30, 12-02)
- `git add <file>`: stage only what you name (✅ 11-30, 12-02)
- `git commit -a`: tracked edits + deletions, never new files (✅ 11-30, 12-02)
- `git <cmd> -h`: quick flag summary; `--help` = full man page (✅ 11-30, 12-01)

## Links

- ⬆ [[Mikoshi/Ripperdoc/Git/Git|Git]]
- [[Mikoshi/Ripperdoc/Git/Quiz|Quiz]]: the live Review Queue
