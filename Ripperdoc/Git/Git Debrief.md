---
title: Git Debrief
source: "[[Mikoshi/Ripperdoc/Git/Git|Git]]"
tags: [ripperdoc, git, jacked-in]
created: 2026-11-21
status: active
---

## Description

Pre-quiz review built from the [[Mikoshi/Ripperdoc/Git/Quiz#Review Queue|Review Queue]]. Read it before jacking in. Most-missed first. Open each self-check and answer it in your head before you peek.

Built from: [[2026-11-20 Git Quiz]] · [[2026-11-21 Git Quiz]] · [[2026-11-23 Git Quiz]] · [[2026-11-24 Git Quiz]] · [[2026-11-25 Git Quiz]] · [[2026-11-26 Git Quiz]] · [[2026-11-27 Git Quiz]] · [[2026-11-28 Git Quiz]] · [[2026-11-30 Git Quiz]] · [[2026-12-01 Git Quiz]] · [[2026-12-02 Git Quiz]] · [[2026-12-03 Git Quiz]] · [[2026-12-05 Git Quiz]] · [[2026-12-06 Git Quiz]] · [[2026-12-07 Git Quiz]] · [[2026-12-08 Git Quiz]] · [[2026-12-09 Git Quiz]]

## Notes

> [!tip] Theme right now: **diverged = merge commit**
> On 12-09 every top-level command was right. What's left: when both branches have new commits, plain `git merge` **creates** a merge commit M with two parents. Only a fast-forward creates nothing.

### 🚚 `git mv` in `status -s` (missed most, 1 of 2 to clear)

`git mv` stages by itself, so its letter goes on the **left**, and the letter is **R**.

> [!success] 12-09: ✅ `R  netrun.c -> deck.c` plus `MM` and `??`, all right. One more ✅ clears it.

Missed: 12-03 🟡 (wrote `MM scanner.c`) · 12-05 🟡 (wrote ` R radar.c`: right column, no `old ->`) · 12-06 ❌ (wrote ` R radar.c` again) · 12-07 🟡 (wrote `R  implant.c`: no `-> cyberware.c`) · 12-08 🟡 (wrote `M_ sandevistan.c -> kerenzikov.c`: M instead of R; also `MM` for an unstaged edit) · ✅ 12-09

```
R  radar.c -> scanner.c   # staged rename, left column, ALWAYS shows old -> new
RM a.c -> b.c             # renamed, then edited without staging
 M c.c                    # edited, never `add`-ed → right column only
```
`git mv` = shell `mv` + stage the rename in one step.

> [!question]- Self-check: clean repo. `git mv a.c b.c`, then `echo x >> c.c`. What does `status -s` show?
> `R  a.c -> b.c` and ` M c.c`.

### 🌱 Branch & HEAD (L2, 1 of 2 to clear)

Missed: 12-06 🟡 (called a branch "a copy of files") · 12-07 ❌ (thought `git branch scanner` put the next commit on `scanner`) · 12-08 ❌ (after `switch netwatch` + commit, said `netwatch` stayed at C; didn't know why `main` didn't move) · ✅ 12-09

```
branch = a name pointing at ONE commit; moves forward when you commit
HEAD   = what's checked out: HEAD → main → C   (or HEAD → C when detached)

git branch scanner      # creates scanner at C, you STAY on main
git commit              # main → D, scanner still at C
git switch scanner      # now HEAD → scanner
git commit              # scanner → E, main still at D
```
A commit moves **exactly one** pointer: the branch HEAD is on. Every other branch stays put. HEAD points at a **branch**, not straight at a commit (unless detached).

Full walkthrough: [[Git Branches and HEAD]]

> [!question]- Self-check: `main` and `x` both at C, HEAD → main. You `git switch x` and commit D. Where are `main`, `x` and HEAD?
> `x` → D, `main` → C, HEAD → `x`.

### ⏩ Fast-forward vs merge commit (L2)

Missed: 12-06 🟡 (didn't name fast-forward; guessed `--force`) · ✅ 12-07 · 12-08 ❌ (thought `--ff-only` fast-forwards a diverged branch; wrote `git merge main scanner`) · 12-09 🟡 (said plain `git merge` on diverged branches creates nothing new)

```
Not diverged → fast-forward: main just slides forward, NOTHING new is created
A---B---C---D---E  main, feature

Diverged → plain `git merge feature` CREATES merge commit M (two parents: F and E)
A---B---C---F---M  main
         \     /
          D---E  feature
```
```bash
git merge feature           # merges feature INTO the branch you're on
git merge --no-ff feature   # force a merge commit even when ff is possible
git merge --ff-only feature # fast-forward or abort: "fatal: Not possible to fast-forward"
```
Both sides have new commits? Then git **has** to make a new commit to tie them together. That's M.

> [!question]- Self-check: `main` = A-B-C-F, `feature` = A-B-C-D-E. On main, `git merge feature`. Draw the result.
> New merge commit M after F, with parents F and E. `main` → M, `feature` stays at E.

### 📋 `git status -s` on new files (1 of 2 to clear)

Missed: 11-25 ❌ · ✅ 11-26 · 11-30 🟡 (wrote `MM` for a new file) · ✅ 12-02 · 12-05 🟡 (wrote `M ` / `MM` in a fresh repo) · ✅ 12-06

```
A  a.txt   new file, staged (never committed, so it's A, not M)
AM a.txt   new file, staged, then edited again
?? b.txt   never `git add`-ed, so it's untracked
```
Not in HEAD = `A` on the left. `M` on the left needs an older version in HEAD.

> [!question]- Self-check: fresh repo. `echo x > n.c`, `git add n.c`, `echo y >> n.c`, `touch m.c`. What does `git status -s` show?
> `AM n.c` and `?? m.c`

### 🏷️ Tags (L2, 1 of 2 to clear)

Missed: 12-07 ❌ (used `-d`, pushed `tag` literally, didn't know annotated vs lightweight) · 12-08 🟡 (wrote `git add tag v3.1 -d`; `push -origin`; annotated vs lightweight ✅) · ✅ 12-09

```bash
git tag -a v2.0 -m "Kiroshi v2 release"   # annotated: tagger, date, message (use for releases)
git tag v2.0                              # lightweight: just a name on a commit
git tag v1.9 a1b2c3d                      # tag an older commit
git push origin v2.0                      # push one tag by name
git push --tags                           # push all tags
git tag -d v2.0                           # 🔴 -d DELETES a local tag
```

> [!question]- Self-check: make an annotated tag `v1.0` with message "first ship" and push only that tag.
> `git tag -a v1.0 -m "first ship"` then `git push origin v1.0`

### 🩹 `git commit --amend` (L3 preview)

Missed: 12-07 ❌ (answered `git reset .`) · 12-09 ❌ (skipped)

```bash
git add config.h
git commit --amend --no-edit   # fold staged changes into the last commit, keep message
git commit --amend -m "msg"    # just fix the message
```
🔴 New hash, so only amend commits you haven't pushed.

> [!question]- Self-check: you committed but forgot `util.h`. Not pushed. Put it in the same commit, same message.
> `git add util.h` then `git commit --amend --no-edit`

### 📡 Remotes: `add`, `fetch`, `-v` (L2, 1 of 2 to clear)

Missed: 12-08 ❌ (wrote `git add upstream <url>`; fetched by URL from `origin`; didn't know `remote -v`) · ✅ 12-09

```bash
git remote add upstream https://github.com/org/repo.git   # name it once
git fetch upstream                                       # then use the NAME
git remote -v                                            # list remotes + URLs
```

> [!question]- Self-check: you cloned your fork. Add the original as `upstream`, download it, and check both remotes.
> `git remote add upstream <url>`, `git fetch upstream`, `git remote -v`

### ✏️ `git branch -m` (L2, 1 of 2 to clear)

Missed: 12-08 🟡 (wrote `git branch -m` with no new name) · ✅ 12-09

```bash
git branch -m new-name            # rename the branch you're on
git branch -m old-name new-name   # rename any branch
```

> [!question]- Self-check: you're on `fixx`. Rename it to `fix`.
> `git branch -m fix`

### 🕰️ `origin/*` is only as fresh as your last fetch (L2, 1 of 2 to clear)

Missed: 12-08 🟡 (assumed `origin/optics` from `git branch -a` was current) · ✅ 12-09

```bash
git fetch origin     # the only thing here that talks to the server
git branch -vv       # [ahead N, behind M] vs the last-fetched origin/*
```
`git branch -a` and `git status` are offline. They show what git knew at the last fetch.

> [!question]- Self-check: `git status` says "up to date with origin/main". Is that guaranteed true right now?
> No, only as of your last fetch. `git fetch` first.

### ↩️ `git restore --staged` (L3 preview)

Missed: 12-08 ❌ (wrote `git restore .`)

```bash
git restore --staged secrets.env   # unstage, keep edits on disk
git restore .                      # 🔴 throw away unstaged edits in EVERY file
```

> [!question]- Self-check: you staged `a.c` by mistake. Unstage it without losing the edits.
> `git restore --staged a.c`

### ⬆️ `git push -u` (L2, 1 of 2 to clear)

Missed: 12-06 🟡 (pushed without `-u`) · ✅ 12-07

```bash
git push -u origin ice-breaker   # push + set upstream → plain push/pull work after
```

> [!question]- Self-check: first push of new branch `scan`, and you want plain `git push` to work from now on.
> `git push -u origin scan`

### 🅿️ Parked

_Empty._

### ✅ Cleared

- `.gitignore` anchoring: slash at start/middle = tied to the `.gitignore` folder; trailing slash only = any depth (✅ 12-08, 12-09)
- Conflict flow: remove all markers → `git add` → `git commit`; bail = `git merge --abort` (✅ 12-07, 12-09)
- `git rm` status: `D ` = staged deletion (left); plain `rm` = ` D` (✅ 12-07, 12-08)
- `.gitignore` depth: `*` doesn't cross `/`; `dir/**/*.ext` for any depth (✅ 12-07, 12-08)
- `git switch -c`: create + switch, modern `checkout -b` (✅ 12-05, 12-07)
- `git show HEAD~N`: open one commit; count from 0 (✅ 12-03, 12-05)
- `git log --oneline -n N`: list = log, open = show (✅ 12-03, 12-05)
- `git status -s` after a commit: committed files disappear, unstaged stay (✅ 12-03, 12-05)
- `git rm --cached`: untrack, keep on disk → `D ` (+ `??` unless ignored) (✅ 12-03, 12-05)
- `git add -A` vs `.`: same from root; `-u` / `commit -a` skip new files (✅ 12-02, 12-05)

## Links

- ⬆ [[Mikoshi/Ripperdoc/Git/Git|Git]]
- [[Mikoshi/Ripperdoc/Git/Quiz|Quiz]]: the live Review Queue
