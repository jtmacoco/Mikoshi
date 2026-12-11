---
title: Git Debrief
source: "[[Mikoshi/Ripperdoc/Git/Git|Git]]"
tags: [ripperdoc, git, jacked-in]
created: 2026-11-21
status: active
---

## Description

Pre-quiz review built from the [[Mikoshi/Ripperdoc/Git/Quiz#Review Queue|Review Queue]]. Read it before jacking in. Most-missed first. Open each self-check and answer it in your head before you peek.

Built from: [[2026-11-20 Git Quiz]] · [[2026-11-21 Git Quiz]] · [[2026-11-23 Git Quiz]] · [[2026-11-24 Git Quiz]] · [[2026-11-25 Git Quiz]] · [[2026-11-26 Git Quiz]] · [[2026-11-27 Git Quiz]] · [[2026-11-28 Git Quiz]] · [[2026-11-30 Git Quiz]] · [[2026-12-01 Git Quiz]] · [[2026-12-02 Git Quiz]] · [[2026-12-03 Git Quiz]] · [[2026-12-05 Git Quiz]] · [[2026-12-06 Git Quiz]] · [[2026-12-07 Git Quiz]] · [[2026-12-08 Git Quiz]] · [[2026-12-09 Git Quiz]] · [[2026-12-10 Git Quiz]]

## Notes

> [!tip] Theme right now: **fast-forward = no new commit**
> On 12-10 you got the merge commit right for diverged branches (twice). The slip: a fast-forward **creates nothing**. Git just slides the pointer. Also, a remote's **name** is what you fetch: `git fetch upstream`.

### ⏩ Fast-forward vs merge commit (L2, missed most)

Missed: 12-06 🟡 (didn't name fast-forward; guessed `--force`) · ✅ 12-07 · 12-08 ❌ (thought `--ff-only` fast-forwards a diverged branch; wrote `git merge main scanner`) · 12-09 🟡 (said plain `git merge` on diverged branches creates nothing new) · 12-10 🟡 (said a fast-forward "creates a fast forward commit")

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
Fast-forward = **zero** new commits. Merge commit = **one** new commit with two parents. Nothing in between.

> [!question]- Self-check: `main` at B, `feature` = A-B-D-E. On main, `git merge feature`. How many new commits? Where's `main`?
> Zero. `main` slides to E.

> [!question]- Self-check: `main` = A-B-C-F, `feature` = A-B-C-D-E. On main, `git merge feature`. Draw the result.
> New merge commit M after F, with parents F and E. `main` → M, `feature` stays at E.

### 📡 Remotes: `add`, `fetch`, `-v` (L2)

Missed: 12-08 ❌ (wrote `git add upstream <url>`; fetched by URL from `origin`; didn't know `remote -v`) · ✅ 12-09 · 12-10 ❌ (`git fetch origin` instead of `upstream`; `git remote --config` isn't a flag)

```bash
git remote add upstream https://github.com/org/repo.git   # name it once
git fetch upstream                                       # then use the NAME you just added
git remote -v                                            # list remotes + URLs (v = verbose)
```
`origin` = your fork. `upstream` = the original. New changes live in the original → fetch `upstream`.

> [!question]- Self-check: you cloned your fork. Add the original as `upstream`, download it, and check both remotes.
> `git remote add upstream <url>`, `git fetch upstream`, `git remote -v`

### ⬆️ `git push -u` + reading "no upstream" (L2)

Missed: 12-06 🟡 (pushed without `-u`) · ✅ 12-07 · 12-10 🟡 (said no `[...]` = "not committed"; pushed without `-u`)

```bash
git push -u origin ice-breaker   # push + set upstream → plain push/pull work after
git branch -vv                   # [origin/x: ahead 2] = tracking; no [...] = NO upstream
```
No `[...]` means the branch isn't linked to a remote branch. It can still have plenty of commits.

> [!question]- Self-check: `git branch -vv` shows `scan 3f2a1c9 Fix radar` with no brackets. What does that mean, and how do you fix it?
> No upstream set. `git push -u origin scan`.

### ↩️ `git restore --staged` (L3 preview)

Missed: 12-08 ❌ (wrote `git restore .`) · 12-10 🟡 (left out the file name)

```bash
git restore --staged secrets.env   # unstage, keep edits on disk (needs a path)
git restore .                      # 🔴 throw away unstaged edits in EVERY file
```

> [!question]- Self-check: you staged `a.c` by mistake. Unstage it without losing the edits.
> `git restore --staged a.c`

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

### 🗑️ `git branch -D` and orphaned commits (L2)

Missed: 12-10 🟡 (right flag, didn't say what happens to the unmerged commit)

```bash
git log main..mantis        # what you'd lose: commits on mantis, not on main
git branch -D mantis        # 🔴 force delete; commit D now has no branch pointing at it
git reflog                  # D's sha is still in here (until gc, ~30+ days)
git branch mantis <sha>     # bring the branch back
```

> [!question]- Self-check: you `-D`-ed a branch with one unmerged commit. Get it back.
> `git reflog` to find the sha, then `git branch <name> <sha>`.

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

### 🅿️ Parked

_Empty._

### ✅ Cleared

- `git mv` status: `R  old -> new` (left column); `RM` if edited after (✅ 12-09, 12-10)
- Branch & HEAD: a commit moves only HEAD's branch; see [[Git Branches and HEAD]] (✅ 12-09, 12-10)
- `git status -s` new files: `A ` staged new, `AM` edited after, `??` never added (✅ 12-06, 12-10)
- Tags: `git tag -a v1 -m "..."`, `git push origin v1`; annotated = full object (✅ 12-09, 12-10)
- `.gitignore` anchoring: slash at start/middle = tied to the `.gitignore` folder; trailing slash only = any depth (✅ 12-08, 12-09)
- Conflict flow: remove all markers → `git add` → `git commit`; bail = `git merge --abort` (✅ 12-07, 12-09)
- `git rm` status: `D ` = staged deletion (left); plain `rm` = ` D` (✅ 12-07, 12-08)
- `.gitignore` depth: `*` doesn't cross `/`; `dir/**/*.ext` for any depth (✅ 12-07, 12-08)
- `git switch -c`: create + switch, modern `checkout -b` (✅ 12-05, 12-07)
- `git show HEAD~N`: open one commit; count from 0 (✅ 12-03, 12-05)

## Links

- ⬆ [[Mikoshi/Ripperdoc/Git/Git|Git]]
- [[Mikoshi/Ripperdoc/Git/Quiz|Quiz]]: the live Review Queue
