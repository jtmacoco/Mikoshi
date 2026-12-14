---
title: Git Debrief
source: "[[Mikoshi/Ripperdoc/Git/Git|Git]]"
tags: [ripperdoc, git, jacked-in]
created: 2026-11-21
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Git/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-13 Git Quiz]]

## Focus

1. Fast-forward vs merge commit 🟡 ✅ ❌ 🟡 🟡 ❌ ❌
2. `git branch -D` 🟡 ❌ 🟡
3. Remotes: `add`, `fetch`, `-v` ❌ ✅ ❌ 🟡 ✅

## Notes

### Fast-forward vs merge commit
🟡 ✅ ❌ 🟡 🟡 ❌ ❌ · last slip: diverged merge "makes nothing", `--ff-only` "forces", `--no-ff` "no commit"

```
fast-forward:  A-B-C-D-E        main just slides to E, nothing new
merge commit:  A-B-C-F---M      main → M (new commit, parents F and E)
                    \   /
                     D-E        feature
```
- Fast-forward = **zero** new commits. Merge commit = **one**, with two parents. Nothing in between.
- Plain `git merge x` never fails on diverged branches. It makes the merge commit.
- `--ff-only` = "fast-forward or abort" (a safety check, not a force). `--no-ff` = always make a merge commit.

> [!info]- New to this?
> | Command | Not diverged | Diverged |
> |---|---|---|
> | `git merge` | fast-forward (no commit) | merge commit M |
> | `git merge --ff-only` | fast-forward | refuses, aborts |
> | `git merge --no-ff` | merge commit M | merge commit M |

> [!question]- Self-check: `main` at F, `feature` at E, both off C. `git merge --ff-only feature`?
> Aborts: "Not possible to fast-forward". Nothing changes.


### `git branch -D` and orphaned commits
🟡 ❌ 🟡 · last slip: stopped at `git reflog`, never recreated the branch

```bash
git branch -D mantis       # 🔴 deletes the LABEL; the commit stays, just unpointed
git reflog                 # find its sha (kept until gc, ~30+ days)
git branch mantis <sha>    # bring the branch back
```
- A branch is a pointer. Deleting it never deletes commits.
- `git reset` moves the branch you're on. Wrong tool here.

> [!question]- Self-check: you `-D`-ed a branch with one unmerged commit. Get it back.
> `git reflog` to find the sha, then `git branch <name> <sha>`.


### Remotes: `add`, `fetch`, `-v`
❌ ✅ ❌ 🟡 ✅ · last slip: `git remote fetch` (not a command)

```bash
git remote add upstream https://github.com/org/repo.git   # name it once
git fetch upstream                                       # fetch is top-level, by NAME
git remote -v                                            # list remotes + URLs
```
- `git remote` only manages the list (add, remove, rename, `-v`). Downloading is `git fetch`.
- `origin` = your fork. `upstream` = the original.

> [!question]- Self-check: you cloned your fork. Add the original as `upstream`, download it, and check both remotes.
> `git remote add upstream <url>`, `git fetch upstream`, `git remote -v`


### `git push -u` + reading "no upstream"
🟡 ✅ 🟡 🟡 ✅ · last slip: read "no upstream" right, still pushed without `-u`

```bash
git push -u origin ice-breaker   # push + set upstream; plain push/pull work after
git branch -u origin/ice-breaker # forgot -u? set it afterwards
```
- No `[...]` in `git branch -vv` = no upstream. First push of a new branch always gets `-u`.

> [!question]- Self-check: `git branch -vv` shows `scan 3f2a1c9 Fix radar` with no brackets. What does that mean, and how do you fix it?
> No upstream set. `git push -u origin scan`.


### `git commit --amend`
❌ ❌ ❌ ✅ · last slip: skipped · ⚡ preview

```bash
git add config.h
git commit --amend --no-edit   # fold staged changes into the last commit, keep message
git commit --amend -m "msg"    # just fix the message
```
- 🔴 It makes a new hash, so only amend commits you haven't pushed.

> [!info]- New to this?
> `--amend` doesn't edit the old commit. It builds a replacement from the old commit + whatever is staged now, then moves the branch to it. The old one is orphaned (still in `git reflog`). `--no-edit` skips the editor and reuses the message.

> [!question]- Self-check: you committed but forgot `util.h`. Not pushed. Put it in the same commit, same message.
> `git add util.h` then `git commit --amend --no-edit`


### `git restore --staged`
❌ 🟡 · last slip: left out the file name · ⚡ preview

```bash
git restore --staged secrets.env   # unstage, keep edits on disk (needs a path)
git restore .                      # 🔴 throws away unstaged edits in EVERY file
```

> [!question]- Self-check: you staged `a.c` by mistake. Unstage it without losing the edits.
> `git restore --staged a.c`


### `git merge --abort`: bail out of a conflicted merge
🟡 ✅ · last slip: used `git restore .` 🔴

```bash
git merge --abort    # files back + "merging" state cleared
git restore .        # 🔴 discards edits but git is STILL mid-merge
```
- `git status` says "You have unmerged paths" while you're mid-merge.

> [!question]- Self-check: merge conflict in 3 files, you want out entirely. One command?
> `git merge --abort`

### `git branch -a` / `-v`: list branches
❌ · last slip: said plain `git branch` and `git remote -v`

```bash
git branch -a     # local + remote-tracking (remotes/origin/main …)
git branch -v     # each branch + last commit sha + subject
git branch -vv    # same, plus upstream in [...]
```
- `git remote -v` lists remotes, not branches.

> [!question]- Self-check: see every branch, including `origin/*` ones.
> `git branch -a`

### `git push --tags` vs `--follow-tags`
❌ · last slip: used `--follow-tags` to push all tags

```bash
git push origin --tags         # every local tag
git push --follow-tags         # only annotated tags on commits being pushed
```
- Lightweight tags never go with `--follow-tags`.

> [!question]- Self-check: you made 3 tags (one lightweight). Push all of them in one go.
> `git push origin --tags`

## Parked

_Empty._

## Cleared

- `git branch -m`: `-m new` renames current; `-m old new` renames any · cleared 2026-12-12
- `origin/*` freshness: only as of last fetch; `git fetch` before trusting `branch -a` / `status` · cleared 2026-12-12
- `git mv` status: `R  old -> new` (left column); `RM` if edited after · cleared 2026-12-10
- Branch & HEAD: a commit moves only HEAD's branch; see [[Git Branches and HEAD]] · cleared 2026-12-10
- `git status -s` new files: `A ` staged new, `AM` edited after, `??` never added · cleared 2026-12-10
- Tags: `git tag -a v1 -m "..."`, `git push origin v1`; annotated = full object · cleared 2026-12-10
- `.gitignore` anchoring: a slash at the start or middle ties it to that folder; trailing slash only = any depth · cleared 2026-12-09
- Conflict flow: remove all markers → `git add` → `git commit`; bail = `git merge --abort` · cleared 2026-12-09
- `git rm` status: `D ` = staged deletion (left); plain `rm` = ` D` · cleared 2026-12-08
- `.gitignore` depth: `*` doesn't cross `/`; `dir/**/*.ext` for any depth · cleared 2026-12-08

## Links

- ⬆ [[Mikoshi/Ripperdoc/Git/Git|Git]]
- [[Mikoshi/Ripperdoc/Git/Quiz|Quiz]]: the live Review Queue
