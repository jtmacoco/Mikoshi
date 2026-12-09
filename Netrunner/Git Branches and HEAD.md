---
title: Git Branches and HEAD
source: "[[Netrunner]]"
tags: [netrunner, git]
type: concept
created: 2026-12-08
---

## What is a branch / HEAD

- **Branch** = a name that points at **one** commit. That's all it is: a file holding a hash (`cat .git/refs/heads/main`). No files are copied.
- **HEAD** = what you have checked out. Usually it points at a branch: `HEAD → main → C`. Detached = `HEAD → C` directly.
- **The one rule:** a commit moves **exactly one** pointer, the branch HEAD is on. Every other branch stays where it was.

---
## Analogy

Commits are rooms in a building you can only add on to. Branches are name tags on rooms. HEAD is "you are here". When you build a new room, only the tag you're standing next to moves to it.

---

## Example / Usage

**Start**

```
A---B---C  main   (HEAD → main)
```

**`git branch scanner`**: creates a pointer. You **don't move**.

```
A---B---C  main, scanner   (HEAD → main)
```

**`git commit`** (still on `main`): `main` moves, `scanner` stays.

```
A---B---C---D  main   (HEAD → main)
        ^
        scanner
```

**`git switch scanner`**: only HEAD moves, and your files change to C.

```
A---B---C---D  main
        ^
        scanner   (HEAD → scanner)
```

**`git commit`** (now on `scanner`): `scanner` moves, `main` stays.

```
A---B---C---D  main
         \
          E  scanner   (HEAD → scanner)
```

| Command | What moves |
|---|---|
| `git branch x` | Nothing. Creates `x` where you are |
| `git switch x` | HEAD → `x` (files update) |
| `git switch -c x` | Creates `x`, then HEAD → `x` |
| `git commit` | The branch HEAD is on → the new commit |
| `git merge y` | The branch HEAD is on (fast-forward or new merge commit). `y` stays |
| `git switch --detach C` | HEAD → C directly, no branch |

---

## When to Use

- Predicting a graph: find HEAD first, and only that branch moves on commit.
- Before committing: `git status` line 1 (`On branch ...`) tells you which pointer is about to move.
- Checking pointers: `git log --oneline --graph --all` shows every branch label.

---

## Watch Out For

- `git branch x` doesn't switch. The next commit still lands on your old branch. Use `git switch -c x` to create and move.
- Branch names mean nothing to git. Being "on the feature branch" is just where HEAD points.
- Detached HEAD: commits made there belong to no branch. Keep them with `git switch -c <name>` before leaving, or dig them out later with `git reflog`.

## Links

- ⬆ [[Netrunner]]
- [[Netrunner/Quick Hacks/Git|Git Quick Hack]]: `git branch` and HEAD commands
