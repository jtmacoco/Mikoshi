---
title: Git Debrief
source: "[[Mikoshi/Ripperdoc/Git/Git|Git]]"
tags: [ripperdoc, git, jacked-in]
created: 2026-11-21
status: active
---

## Description

Pre-quiz review built from the [[Mikoshi/Ripperdoc/Git/Quiz#Review Queue|Review Queue]]. Read it before jacking in. Most-missed first. Open each self-check and answer it in your head before you peek.

Built from: [[2026-11-20 Git Quiz]] · [[2026-11-21 Git Quiz]] · [[2026-11-23 Git Quiz]] · [[2026-11-24 Git Quiz]] · [[2026-11-25 Git Quiz]] · [[2026-11-26 Git Quiz]] · [[2026-11-27 Git Quiz]] · [[2026-11-28 Git Quiz]] · [[2026-11-30 Git Quiz]] · [[2026-12-01 Git Quiz]] · [[2026-12-02 Git Quiz]] · [[2026-12-03 Git Quiz]] · [[2026-12-05 Git Quiz]]

## Notes

> [!tip] Theme right now: the **left column**
> Left = index vs HEAD (what's staged). Anything `git add`, `git mv` or `git rm` did goes on the **left**. And with no commit yet, a staged file is `A`, never `M`.

### 📋 `git status -s` on new files (missed most)

Missed: 11-25 ❌ · ✅ 11-26 · 11-30 🟡 (wrote `MM` for a new file) · ✅ 12-02 · 12-05 🟡 (wrote `M ` / `MM` in a fresh repo)

```
A  a.txt   new file, staged (never committed, so it's A, not M)
AM a.txt   new file, staged, then edited again
?? b.txt   never `git add`-ed, so it's untracked
```
Not in HEAD = `A` on the left. `M` on the left needs an older version in HEAD. In a fresh `git init` there's no HEAD, so every staged file is `A`.

> [!question]- Self-check: fresh repo. `echo x > n.c`, `git add n.c`, `echo y >> n.c`, `touch m.c`. What does `git status -s` show?
> `AM n.c` and `?? m.c`

### 🚚 `git mv` / `git rm` in `status -s`

These commands stage by themselves, so their letter goes on the **left**.

#### `git mv`
Missed: 12-03 🟡 (wrote `MM scanner.c`) · 12-05 🟡 (wrote ` R radar.c`: right column, no `old ->`)

```
R  radar.c -> scanner.c   # staged rename, left column, shows old -> new
RM a.c -> b.c             # renamed, then edited without staging
```
`git mv` = shell `mv` + stage the rename in one step.

> [!question]- Self-check: `git mv a.c b.c`, then you edit `b.c` without staging. What does `status -s` show?
> `RM a.c -> b.c`: staged rename, unstaged edit.

#### `git rm`
Missed: 12-05 🟡 (wrote ` D old.c`)

```
D  old.c    # git rm: deleted from disk AND staged (left)
 D old.c    # plain shell rm: deleted, not staged (right)
```

> [!question]- Self-check: `rm a.c` vs `git rm b.c`. What does `status -s` show for each?
> ` D a.c` (unstaged) and `D  b.c` (staged)

### 🙈 `.gitignore`: `*` doesn't cross `/` (1 of 2 to clear)

Missed: 12-02 🟡 (thought `docs/*.pdf` matches `docs/old/spec.pdf`) · 12-03 🟡 (got "not recursive" right, didn't give `logs/**/*.txt`) · ✅ 12-05

```gitignore
docs/*.pdf      # docs/a.pdf only, NOT docs/old/b.pdf
docs/**/*.pdf   # any depth under docs/
*.pdf           # no slash → any depth, anywhere
```
A pattern with a slash in it is tied to that path. `*` matches anything except `/`. `**` crosses folders.

> [!question]- Self-check: does `logs/*.txt` ignore `logs/2026/run.txt`? How do you catch it?
> No. Use `logs/**/*.txt`, or just `logs/` to ignore the whole folder.

#### Anchoring: a slash at the start or middle ties the pattern to the folder (1 of 2 to clear)
Missed: 12-03 🟡 (thought `logs/*.txt` matches `src/logs/boot.txt`) · ✅ 12-05

```gitignore
logs/*.txt    # slash in middle → only <gitignore dir>/logs/, NOT src/logs/
/build/       # leading slash → root only
build/        # trailing slash only → any build/ folder, any depth
*.txt         # no slash → anywhere
```
Ask "is there a `/` before the end?" If yes, it's anchored. Prefix it with `**/` to match anywhere: `**/logs/*.txt`.

> [!question]- Self-check: root `.gitignore` has `cache/*.tmp`. Is `app/cache/a.tmp` ignored? What pattern catches it?
> No, it's anchored to the root. Use `**/cache/*.tmp`.

### 🌿 `git switch -c` (L2, 1 of 2 to clear)

Missed: 12-03 🟡 (gave `checkout -b`, didn't know the modern form) · ✅ 12-05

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

- `git show HEAD~N`: open one commit; count from 0 (✅ 12-03, 12-05)
- `git log --oneline -n N`: list = log, open = show (✅ 12-03, 12-05)
- `git status -s` after a commit: committed files disappear, unstaged stay (✅ 12-03, 12-05)
- `git rm --cached`: untrack, keep on disk → `D ` (+ `??` unless ignored) (✅ 12-03, 12-05)
- `git add -A` vs `.`: same from root; `-u` / `commit -a` skip new files (✅ 12-02, 12-05)
- `git diff` vs `--staged`: `diff` = index → working tree, `--staged` = HEAD → index (✅ 12-02, 12-03)
- `git diff --staged`: stops at the last thing you `add`-ed (✅ 12-02, 12-03)
- `git branch -d` vs `-D`: `-d` deletes merged, refuses unmerged; `-D` forces (✅ 12-01, 12-02)
- `git config --global core.editor <cmd>` (✅ 12-01, 12-02)
- `.gitignore` negation: `!file` after the pattern it overrides (✅ 12-01, 12-02)

## Links

- ⬆ [[Mikoshi/Ripperdoc/Git/Git|Git]]
- [[Mikoshi/Ripperdoc/Git/Quiz|Quiz]]: the live Review Queue
