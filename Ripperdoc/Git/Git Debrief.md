---
title: Git Debrief
source: "[[Mikoshi/Ripperdoc/Git/Git|Git]]"
tags: [ripperdoc, git, jacked-in]
created: 2026-11-21
status: active
---

## Description

Pre-quiz review built from the [[Mikoshi/Ripperdoc/Git/Quiz#Review Queue|Review Queue]]. Read it before jacking in. Most-missed first. Open each self-check and answer it in your head before you peek.

Built from: [[2026-11-20 Git Quiz]] · [[2026-11-21 Git Quiz]] · [[2026-11-23 Git Quiz]] · [[2026-11-24 Git Quiz]] · [[2026-11-25 Git Quiz]] · [[2026-11-26 Git Quiz]] · [[2026-11-27 Git Quiz]] · [[2026-11-28 Git Quiz]]

## Notes

### 📐 The diff family (missed most)

Missed: `diff` vs `--staged` 11-20 ❌ · 11-21 🟡 · 11-23 🟡 · 11-25 🟡 · ✅ 11-26 · 11-27 🟡 (`--staged` → 4→9, ran past the staged 6) · 11-28 🟡 (pairs right, output wrong: gave one value each)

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

The 11-27 slip: `--staged` **stops at the staging area**. Unstaged edits never show up in it. If you see the newest value in your answer for `--staged`, check whether it was ever `git add`-ed.

The 11-28 slip: a diff shows the **change between** two areas, not one area's value. If both areas match, it prints nothing.

> [!question]- Self-check: HEAD has `5`. You write `30`, `git add`, and stop. What does each diff show?
> `git diff` → nothing (index and working tree are both 30) · `git diff --staged` → 5→30

> [!question]- Self-check: HEAD has `v0`. You write `v1`, `git add`, then write `v2`. What does each diff show?
> `git diff` → v1→v2 · `git diff --staged` → v0→v1 · `git diff HEAD` → v0→v2

> [!question]- Self-check: HEAD has `a`. You write `b`, `git add`, write `c`, `git add`, write `d`. What does `git diff --staged` show?
> a→c. The last thing staged was `c`. `d` is only in the working tree.

### ⚡ `git branch -d` vs `-D` (Level 2 preview, missed 4×, 1 of 2 to clear)

Missed: 11-21 ❌ (reversed) · 11-24 🟡 (used `-d` on the unmerged branch) · 11-26 🟡 (thought `-d` deletes an unmerged branch safely) · 11-27 🟡 (same again) · ✅ 11-28

```bash
git branch -d feature   # safe: REFUSES if feature has unmerged commits
                        # error: The branch 'feature' is not fully merged.
git branch -D feature   # 🔴 force: deletes even if unmerged
```
"Safe" means `-d` won't run at all on an unmerged branch. It doesn't delete and keep the commits. If you `-D` by accident, `git reflog` still has the hash, and `git branch feature <sha>` brings it back.

Say it like this: **`-d` = delete if done. `-D` = Delete Dammit.**

> [!question]- Self-check: `experiment` has 2 unmerged commits. What does `git branch -d experiment` do?
> Nothing gets deleted. Git errors with "not fully merged". You need `-D` to force it.

### 🔁 `log` vs `show` vs `HEAD~N`

#### `git show HEAD~N`
Missed: 11-24 ❌ (used `diff HEAD~1`) · ✅ 11-25 · 11-26 🟡 (wrote `git show -n 1`, which is HEAD) · ✅ 11-27 · 11-28 🟡 (wrote `git show -n 3`)

```bash
git show HEAD~1          # message + diff of the commit one before HEAD
git show HEAD~1 --stat   # just the files it touched
git diff HEAD~1          # HEAD~1 → working tree (≠ one commit!)
```
You **pick** the commit with `HEAD~N` or a hash. `-n` only limits *how many*: `show -n 1` is just HEAD, and `show -n 3` is the latest three.

> [!question]- Self-check: open the commit two before the latest one.
> `git show HEAD~2`

#### `git log --oneline -n N`
Missed: 11-20 🟡 · ✅ 11-23 · 11-26 🟡 (used `git show --oneline -n 2`) · ✅ 11-27 (1 of 2 to clear)

```bash
git log --oneline -n 5    # last 5, one line each
git log --oneline -5      # same
```
`log` = **list** commits (walks history). `show` = **open** one commit (message + diff).

> [!question]- Self-check: list the last 3 commits, one line each.
> `git log --oneline -3`

### 🗑️ `git status -s` deletions (missed twice, 1 of 2 to clear)

Missed: 11-26 ❌ (wrote `MM` / `??`) · 11-27 ❌ (wrote `??` / ` M`) · ✅ 11-28

```
 D old.c   deleted with shell rm: working tree only, NOT staged
D  old.c   deleted with git rm: deletion staged
```
A deleted file gets a **`D`**, never `??` (that's new + untracked) and never `M` (that's edited). The only question is the column: left = index (staged), right = working tree. Fix an unstaged ` D` with `git rm old.c` or `git add old.c`.

> [!question]- Self-check: you ran `rm notes.md` and then `git add -A`. What does `status -s` show?
> `D  notes.md`, with the deletion now staged.

> [!question]- Self-check: clean tree. `rm a.c`, then `git rm b.c`. What does `status -s` show?
> ` D a.c` (unstaged) and `D  b.c` (staged)

### 📜 Help & config

#### `git config --global core.editor`
Missed: 11-23 🟡 · ✅ 11-24 · 11-28 🟡 (typed `confg`, `vim` instead of `nvim`)

```bash
git config --global core.editor nvim
```
The value is the command that launches the editor, so it has to be the exact one you want.

> [!question]- Self-check: make `nano` your default editor everywhere.
> `git config --global core.editor nano`

#### `git <cmd> -h` vs `--help`
Missed: 11-21 🟡 · ✅ 11-24 · 11-28 ❌ (left blank)

```bash
git log -h        # quick flag summary
git log --help    # full man page (= git help log)
```

> [!question]- Self-check: show the quick flag list for `git add`.
> `git add -h`

### 🆕 Staging & starting (new 11-28)

#### `git init`
Missed: 11-28 🟡 (guessed `git clone`)

```bash
git init          # make the current folder a repo
git clone <url>   # copy a repo that already exists
```
`init` creates `.git/` and leaves your files alone.

> [!question]- Self-check: `~/mods` has code but no repo. First command, from inside it?
> `git init`

#### `git add <file>`
Missed: 11-28 ❌ (staged the file to leave out, skipped the new one)

```bash
git add grid.c grid.h
git commit -m "grid: add header"
```
Only what you name goes in. Check with `git diff --staged --stat`, and close the quote on `-m`.

> [!question]- Self-check: `a.c` and `b.c` are modified, `a.h` is new. Commit only `a.c` and `a.h`.
> `git add a.c a.h`, then `git commit -m "msg"`

#### `git commit -a`
Missed: 11-28 ❌ (back after clearing: used `-am` for a partial commit with a new file)

```bash
git commit -am "msg"   # every tracked edit + deletion, never new files
```
It's all or nothing for tracked files, so it can't leave one out.

> [!question]- Self-check: `x.c` is modified, `y.c` is new. What does `git commit -am "m"` record?
> Only `x.c`. `y.c` stays `??`.

#### `git rm --cached`
Missed: 11-28 🟡 (back after clearing: missed the staged deletion)

```
D  keys.txt   deletion staged (in HEAD, not in index)
?? keys.txt   still on disk, now untracked
```
The file stays on disk, but the next commit removes it from the repo.

> [!question]- Self-check: after `git rm --cached a.env`, is it on disk, and what does `status -s` show?
> Yes. `D  a.env` and `?? a.env`

#### `git status -s` tracked edits
Missed: 11-28 🟡 (left the edited file out)

```
 M ice.c   tracked, edited, not staged
```
Every changed file gets a line, not just deletions. Left = staged, right = working tree.

> [!question]- Self-check: clean tree. `git rm a.c`, then edit `b.c`. What does `status -s` show?
> `D  a.c` and ` M b.c`

### 📋 Status & config (1 of 2 to clear)

#### `git status -s` on new files
Missed: 11-25 ❌ · ✅ 11-26 (1 of 2 to clear)

```
A  a.txt   new file, staged (never committed, so it's A, not M)
AM a.txt   new file, staged, then edited again
?? b.txt   never `git add`-ed, so it's untracked
```

> [!question]- Self-check: fresh repo. `echo x > n.c`, `git add n.c`, `echo y >> n.c`, `touch m.c`. What does `git status -s` show?
> `AM n.c` and `?? m.c`

#### `git config --global user.name / user.email`
Missed: 11-25 🟡 (missing closing quote) · ✅ 11-26 (1 of 2 to clear)

```bash
git config --global user.name "Jordan T"
git config --global user.email "jt@example.com"
```
Quote values that have spaces. An unclosed `"` leaves the shell waiting at `>`.

> [!question]- Self-check: check which email git will use in this repo.
> `git config user.email`

### 🅿️ Parked

None right now.

### ✅ Cleared

- `.gitignore` root anchor: `/build/` = root only, `build/` = any depth (✅ 11-26, 11-27)
- `git config --list --show-origin`: every setting + its file (✅ 11-21, 11-27)
- Commit message format: short imperative subject, blank line, why-body, one change per commit (✅ 11-25, 11-26)
- `git diff HEAD`: HEAD → working tree, staged + unstaged together (✅ 11-25, 11-26)
- `git add .` vs `-A`: same changes, `.` = current dir only, `-A` = whole repo (✅ 11-23, 11-26)
- `git mv`: rename + stage in one step (✅ 11-23, 11-26)
- `git status -s` columns: left = staged, right = working tree (✅ 11-23, 11-24)
- `.gitignore` doesn't affect tracked files: run `git rm --cached` first (✅ 11-21, 11-23)

## Links

- ⬆ [[Mikoshi/Ripperdoc/Git/Git|Git]]
- [[Mikoshi/Ripperdoc/Git/Quiz|Quiz]]: the live Review Queue
