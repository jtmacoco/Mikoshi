---
title: Git Debrief
source: "[[Mikoshi/Ripperdoc/Git/Git|Git]]"
tags: [ripperdoc, git, jacked-in]
created: 2026-11-21
status: active
---

## Description

Pre-quiz review built from the [[Mikoshi/Ripperdoc/Git/Quiz#Review Queue|Review Queue]]. Read it before jacking in. Most-missed first. Open each self-check and answer it in your head before you peek.

Built from: [[2026-11-20 Git Quiz]] · [[2026-11-21 Git Quiz]] · [[2026-11-23 Git Quiz]] · [[2026-11-24 Git Quiz]] · [[2026-11-25 Git Quiz]] · [[2026-11-26 Git Quiz]] · [[2026-11-27 Git Quiz]] · [[2026-11-28 Git Quiz]] · [[2026-11-30 Git Quiz]] · [[2026-12-01 Git Quiz]] · [[2026-12-02 Git Quiz]] · [[2026-12-03 Git Quiz]] · [[2026-12-05 Git Quiz]] · [[2026-12-06 Git Quiz]] · [[2026-12-07 Git Quiz]]

## Notes

> [!tip] Theme right now: **what moves when you commit** + `.gitignore` anchoring + tags
> Only the branch `HEAD` points at moves. `git branch x` creates `x` and leaves you where you were. A `.gitignore` pattern with a slash before the end is tied to its folder.

### 🚚 `git mv` / `git rm` in `status -s` (missed most)

These commands stage by themselves, so their letter goes on the **left**.

> [!success] 12-07: both in the left column for the first time. Now don't forget the new name on a rename.
> Did a **git command** touch it (`add`, `mv`, `rm`)? → left. Did only your **editor** touch it? → right.

#### `git mv`
Missed: 12-03 🟡 (wrote `MM scanner.c`) · 12-05 🟡 (wrote ` R radar.c`: right column, no `old ->`) · 12-06 ❌ (wrote ` R radar.c` again) · 12-07 🟡 (wrote `R  implant.c`: right column, no `-> cyberware.c`)

```
R  radar.c -> scanner.c   # staged rename, left column, ALWAYS shows old -> new
RM a.c -> b.c             # renamed, then edited without staging
```
`git mv` = shell `mv` + stage the rename in one step.

> [!question]- Self-check: `git mv a.c b.c`, then you edit `b.c` without staging. What does `status -s` show?
> `RM a.c -> b.c`: staged rename, unstaged edit.

#### `git rm` (1 of 2 to clear)
Missed: 12-05 🟡 (wrote ` D old.c`) · 12-06 ❌ (wrote ` D legacy.c` again) · ✅ 12-07

```
D  old.c    # git rm: deleted from disk AND staged (left)
 D old.c    # plain shell rm: deleted, not staged (right)
```

> [!question]- Self-check: `rm a.c` vs `git rm b.c`. What does `status -s` show for each?
> ` D a.c` (unstaged) and `D  b.c` (staged)

### 🙈 `.gitignore`: anchoring + `*` doesn't cross `/`

#### Anchoring: a slash at the start or middle ties the pattern to the folder
Missed: 12-03 🟡 (thought `logs/*.txt` matches `src/logs/boot.txt`) · ✅ 12-05 · 12-06 🟡 (thought `logs/*.log` matches `src/logs/net.log`) · 12-07 🟡 (wrote `/dumps/dumps/*.bin` for root-only; got "no" for `tools/dumps/` but gave the wrong reason)

```gitignore
logs/*.txt    # slash in middle → only <gitignore dir>/logs/, NOT src/logs/
/build/       # leading slash → root only
build/        # trailing slash only → any build/ folder, any depth
*.txt         # no slash → anywhere
**/logs/*.txt # logs/ at any depth
```
Ask "is there a `/` before the end?" If yes, it's anchored, and adding a leading `/` changes nothing. Write the folder name **once**: the pattern is relative to the `.gitignore`'s folder.

> [!question]- Self-check: root `.gitignore` has `cache/*.tmp`. Is `app/cache/a.tmp` ignored? What pattern catches it?
> No, it's anchored to the root. Use `**/cache/*.tmp`.

#### Depth: `*` doesn't cross `/` (1 of 2 to clear)
Missed: 12-02 🟡 (thought `docs/*.pdf` matches `docs/old/spec.pdf`) · 12-03 🟡 (didn't give `logs/**/*.txt`) · ✅ 12-05 · 12-06 🟡 (gave `/logs/*.log` for any depth) · ✅ 12-07

```gitignore
docs/*.pdf      # docs/a.pdf only, NOT docs/old/b.pdf
docs/**/*.pdf   # any depth under docs/ (incl. docs/a.pdf — **/ can match zero folders)
*.pdf           # no slash → any depth, anywhere
```

> [!question]- Self-check: does `logs/*.txt` ignore `logs/2026/run.txt`? How do you catch it?
> No. Use `logs/**/*.txt`, or just `logs/` to ignore the whole folder.

### 📋 `git status -s` on new files (1 of 2 to clear)

Missed: 11-25 ❌ · ✅ 11-26 · 11-30 🟡 (wrote `MM` for a new file) · ✅ 12-02 · 12-05 🟡 (wrote `M ` / `MM` in a fresh repo) · ✅ 12-06

```
A  a.txt   new file, staged (never committed, so it's A, not M)
AM a.txt   new file, staged, then edited again
?? b.txt   never `git add`-ed, so it's untracked
```
Not in HEAD = `A` on the left. `M` on the left needs an older version in HEAD. In a fresh `git init` there's no HEAD, so every staged file is `A`.

> [!question]- Self-check: fresh repo. `echo x > n.c`, `git add n.c`, `echo y >> n.c`, `touch m.c`. What does `git status -s` show?
> `AM n.c` and `?? m.c`

### 🌱 Branch & HEAD (L2)

Missed: 12-06 🟡 (called a branch "a copy of files") · 12-07 ❌ (thought `git branch scanner` put the next commit on `scanner`; called it "a firewall")

```
branch = a name pointing at ONE commit; moves forward when you commit
HEAD   = what's checked out: HEAD → main → C   (or HEAD → C when detached)

git branch scanner      # creates scanner at C, you STAY on main
git commit              # main → D, scanner still at C
git switch -c scanner   # create AND move onto it
```
Only the branch `HEAD` points at moves on commit. The branch name means nothing to git. No files are copied: a branch is a tiny file with a hash in it (`cat .git/refs/heads/main`).

> [!question]- Self-check: on `main` at C, you run `git branch x` then commit D. Where are `main`, `x` and HEAD?
> `main` → D, `x` → C, HEAD → `main`.

### 🏷️ Tags (L2)

Missed: 12-07 ❌ (used `-d`, pushed `tag` literally, didn't know annotated vs lightweight)

```bash
git tag -a v2.0 -m "Kiroshi v2 release"   # annotated: author, date, message (use for releases)
git tag v2.0                              # lightweight: just a name on a commit
git push origin v2.0                      # push one tag by name
git push --tags                           # push all tags
git tag -d v2.0                           # 🔴 -d DELETES a local tag
```
Plain `git push` doesn't send tags. `git push --follow-tags` sends commits + their annotated tags.

> [!question]- Self-check: make an annotated tag `v1.0` with message "first ship" and push only that tag.
> `git tag -a v1.0 -m "first ship"` then `git push origin v1.0`

### 🩹 `git commit --amend` (L3 preview)

Missed: 12-07 ❌ (answered `git reset .`)

```bash
git add config.h
git commit --amend --no-edit   # fold staged changes into the last commit, keep message
```
🔴 New hash, so only amend commits you haven't pushed. `git reset .` only unstages, it doesn't touch commits.

> [!question]- Self-check: last commit's message has a typo, not pushed. Fix it without a new commit.
> `git commit --amend -m "fixed message"`

### ⏩ Fast-forward vs `--no-ff` (L2, 1 of 2 to clear)

Missed: 12-06 🟡 (didn't name fast-forward; guessed `--force`) · ✅ 12-07

```bash
git merge feature           # main has nothing new → fast-forward: main slides to feature's tip, no new commit
git merge --no-ff feature   # force a merge commit anyway (keeps the "feature existed" bump)
git merge --ff-only feature # only fast-forward; refuse otherwise
```

> [!question]- Self-check: `A-B-C main`, `feature` = C-D-E. On main, `git merge feature`. Where does main point, and is there a new commit?
> main → E, no new commit (fast-forward).

### ⚔️ Merge conflicts: resolve or abort (L2, 1 of 2 to clear)

Missed: 12-06 🟡 (only "delete the top half"; used `git reset HEAD` to bail) · ✅ 12-07

```bash
<<<<<<< HEAD     # your branch (ours)
=======
>>>>>>> feature  # incoming (theirs)

# resolve: edit until only the wanted code is left, ALL markers gone
git add scanner.c
git commit           # finishes the merge
git merge --abort    # bail out → back to before the merge
```

> [!question]- Self-check: conflict in `a.c`, you fixed it in the editor. What two commands finish the merge?
> `git add a.c` then `git commit`.

### ⬆️ `git push -u` (L2, 1 of 2 to clear)

Missed: 12-06 🟡 (pushed without `-u`) · ✅ 12-07

```bash
git push -u origin ice-breaker   # push + set upstream → plain push/pull work after
git branch -vv                   # shows [origin/ice-breaker: ahead 1]; no [...] = no upstream
```

> [!question]- Self-check: first push of new branch `scan`, and you want plain `git push` to work from now on.
> `git push -u origin scan`

### 🅿️ Parked

_Empty._

### ✅ Cleared

- `git switch -c`: create + switch, modern `checkout -b` (✅ 12-05, 12-07)
- `git show HEAD~N`: open one commit; count from 0 (✅ 12-03, 12-05)
- `git log --oneline -n N`: list = log, open = show (✅ 12-03, 12-05)
- `git status -s` after a commit: committed files disappear, unstaged stay (✅ 12-03, 12-05)
- `git rm --cached`: untrack, keep on disk → `D ` (+ `??` unless ignored) (✅ 12-03, 12-05)
- `git add -A` vs `.`: same from root; `-u` / `commit -a` skip new files (✅ 12-02, 12-05)
- `git diff` vs `--staged`: `diff` = index → working tree, `--staged` = HEAD → index (✅ 12-02, 12-03)
- `git diff --staged`: stops at the last thing you `add`-ed (✅ 12-02, 12-03)
- `git branch -d` vs `-D`: `-d` deletes merged, refuses unmerged; `-D` forces (✅ 12-01, 12-02)
- `git config --global core.editor <cmd>` (✅ 12-01, 12-02)

## Links

- ⬆ [[Mikoshi/Ripperdoc/Git/Git|Git]]
- [[Mikoshi/Ripperdoc/Git/Quiz|Quiz]]: the live Review Queue
