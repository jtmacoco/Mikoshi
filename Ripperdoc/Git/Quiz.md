---
source: "[[Mikoshi/Ripperdoc/Git/Git|Git]]"
tags:
  - ripperdoc
  - git
  - jacked-in
created: 2026-11-20
---

# Git Quiz

Adaptive git practice. Claude follows [[Mikoshi/Ripperdoc/Git/CLAUDE|CLAUDE.md]] to run sessions and updates this note after each one.
Say **"jack in git"** to start. Review [[Git Debrief]] first.

---

## Current Status

| Field | Value |
|---|---|
| Current level | 2 — Punk |
| Sessions at this level | 7 |
| Streak (≥80%) | 0 |
| Streak (<50%) | 0 |
| ⚡ Preview hits at level | 2 |
| Total sessions | 20 |
| Last session | 2026-12-13 — 50% (none) |

| Say | Runs |
|---|---|
| "jack in git" | Full mix at current level |
| "jack in git <topic>" | That topic only (e.g. "rebase", "undo", "bisect") |

---

## Review Queue

Commands/concepts I missed. An item clears after 2 ✅ in separate sessions.

| Command / Concept | Level | Times missed | ✅ since | Last seen |
|---|---|---|---|---|
| Fast-forward vs merge commit: ff creates NO commit (pointer slides); diverged → plain `git merge` makes merge commit; `--ff-only` aborts (not force); `--no-ff` always makes merge commit | 2 | 6 | 0 | 2026-12-13 |
| `git branch -D` 🔴 orphans unmerged commits (doesn't delete them) → recover with `git reflog` + `git branch <name> <sha>` | 2 | 3 | 0 | 2026-12-13 |
| Remotes: `git remote add upstream <url>`, `git fetch upstream` (not `git remote fetch`), `git remote -v` | 2 | 3 | 1 | 2026-12-13 |
| `git push -u origin <branch>` (set upstream); no `[...]` in `branch -vv` = no upstream | 2 | 3 | 1 | 2026-12-13 |
| `git commit --amend --no-edit` (add forgotten file to last commit) | 3 | 3 | 1 | 2026-12-13 |
| `git restore --staged <file>` (unstage, needs a path); `git restore .` 🔴 discards edits | 3 | 2 | 0 | 2026-12-10 |
| `git merge --abort` (bail out of a conflicted merge); not `git restore .` 🔴 | 2 | 1 | 1 | 2026-12-13 |
| `git branch -a` (local + remote-tracking), `git branch -v` (last commit per branch) | 2 | 1 | 0 | 2026-12-13 |
| `git push origin --tags` (all tags) vs `--follow-tags` (annotated tags on pushed commits only) | 2 | 1 | 0 | 2026-12-13 |

### Parked

Queue overflow. Not quizzed, not cleared. Returns when the queue has room, most-missed first.

| Command / Concept | Level | Times missed | ✅ since | Last seen |
|---|---|---|---|---|

---

## Syllabus

### Level 1 — Street Kid · Snapshots & the staging area
- The three areas: working tree → staging area (index) → commits
- Starting: `git init`, `git clone`, `git clone <url> dir`
- Checking state: `git status`, `git status -s`, reading its output
- Staging: `git add file`, `git add .`, `git add -A`, `git rm`, `git rm --cached`, `git mv`
- Committing: `git commit -m`, `git commit -a`, writing a good message (short subject, blank line, body)
- History: `git log`, `git log --oneline`, `git log -n 5`, `git show`
- Diffs: `git diff` (unstaged) vs `git diff --staged` (staged) vs `git diff HEAD`
- Ignoring: `.gitignore` patterns, why already-tracked files ignore `.gitignore`
- Config: `git config --global user.name/user.email`, `git config --list`, `core.editor`
- Help: `git help <cmd>`, `git <cmd> -h`

### Level 2 — Punk · Branches & remotes
- What a branch is (a movable pointer), what `HEAD` is
- Branching: `git branch`, `git branch -a`, `git branch -v`, `git switch`, `git switch -c`, `git checkout -b`
- Deleting & renaming: `git branch -d` vs `-D`, `git branch -m`
- Merging: `git merge`, fast-forward vs merge commit, `--no-ff`, `--ff-only`
- Conflicts: reading `<<<<<<<` / `=======` / `>>>>>>>`, resolve → `git add` → `git commit`, `git merge --abort`
- Remotes: `git remote -v`, `git remote add`, `origin` vs `upstream`
- Syncing: `git fetch` vs `git pull` (fetch + merge), `git pull --rebase`, `git push`, `git push -u origin branch`
- Tracking branches: `origin/main` vs `main`, ahead/behind in `git status`, `git branch -vv`
- Tags: `git tag`, `git tag -a v1.0 -m`, `git push --tags`

### Level 3 — Merc · Undoing things
- Discarding edits: `git restore file`, `git restore --staged file`, `git checkout -- file`
- `git reset --soft` vs `--mixed` vs `--hard`, and what each does to index and working tree
- `git reset HEAD~1` vs `git revert <sha>`: rewrite vs new undo commit, and when to use which
- Fixing the last commit: `git commit --amend`, `--amend --no-edit`
- Stashing: `git stash`, `stash push -m`, `stash list`, `stash pop` vs `stash apply`, `stash drop`, `stash -u`
- Cleaning: `git clean -n` (dry run), `git clean -fd`
- Recovery: `git reflog`, `git reset --hard HEAD@{2}`, getting a deleted branch back
- Detached HEAD: what it means, `git switch -c` to keep work, `git switch -` to leave
- Common scenarios: committed to the wrong branch, committed a secret, need to undo a pushed commit

### Level 4 — Netrunner · Rewriting history
- `git rebase main`: replaying commits, why hashes change
- Rebase conflicts: resolve → `git add` → `git rebase --continue`, `--skip`, `--abort`
- Interactive rebase: `git rebase -i HEAD~N`, `pick`, `reword`, `edit`, `squash`, `fixup`, `drop`, reordering
- Autosquash: `git commit --fixup <sha>`, `git rebase -i --autosquash`
- Cherry-pick: `git cherry-pick <sha>`, ranges, `-x`, `-n`, `--continue/--abort`
- Force pushing: `push -f` vs `--force-with-lease`, the golden rule (don't rewrite shared history)
- Rebase vs merge: when each fits, `pull --rebase`, `rebase.autoStash`
- `git reset` to move a branch, `git branch -f`
- Splitting a commit with `rebase -i` + `edit` + `reset HEAD~`

### Level 5 — Fixer · Digging through history
- Log power: `git log --graph --oneline --all`, `--decorate`, `--author`, `--since`, `--grep`, `-- path`
- Pickaxe: `git log -S 'string'`, `git log -G 'regex'`, `git log -p -- file`, `git log -L :func:file`
- Revisions: `HEAD~2` vs `HEAD^2`, `sha^{tree}`, `main@{yesterday}`
- Ranges: `A..B` vs `A...B`, `git log main..feature`, `git diff main...feature`
- Blame: `git blame file`, `-L 10,20`, `-w`, `-C`, then `git show <sha>`
- Bisect: `git bisect start/bad/good`, `git bisect run ./test.sh`, `git bisect reset`, `skip`
- Searching code: `git grep -n`, `git grep` in an old commit
- Inspecting: `git show sha:path`, `git diff --stat`, `--name-only`, `git shortlog -sn`
- Comparing branches: `git log --left-right --oneline A...B`, `git cherry`

### Level 6 — Legend · Kernel & open-source workflow
- Fork workflow: `remote add upstream`, `fetch upstream`, `rebase upstream/master`, keeping a fork in sync
- Partial staging: `git add -p`, `git restore -p`, `git commit -p`
- Patches: `git format-patch -1`, `format-patch -3 --cover-letter`, `-v2` rerolls, `git am`, `git am --abort`, `git apply --check`
- Kernel conventions: `Signed-off-by` (`commit -s`), subject prefix `subsystem: description`, `Fixes:` tag, `--subject-prefix="PATCH net"`
- Sending: `git send-email`, `--to/--cc`, `scripts/get_maintainer.pl`, `scripts/checkpatch.pl`
- `git range-diff` between patch versions
- Worktrees: `git worktree add`, `list`, `remove`
- Hooks: `.git/hooks/pre-commit`, `commit-msg`, what `--no-verify` skips
- Internals: objects (blob, tree, commit), `git cat-file -p`, `git rev-parse`, refs in `.git/refs`
- Large repos: `clone --depth 1`, `--filter=blob:none`, `sparse-checkout`
- Scenario chains: "rebase your series on latest upstream and send v2", "find which commit broke the build and send a fix"

---

## Session Log

Newest first. Full details live in [[Git Results]].

| Date | Level | Score | Change | Note |
|---|---|---|---|---|
| [[2026-12-13 Git Quiz\|2026-12-13]] | 2 — Punk | 5 / 10 (50%) | none | First ✅ on remotes, `push -u`, `merge --abort`, `--amend`; ff vs merge (6th miss, `--no-ff` too) + `branch -a`/`-v` weakest |
| [[2026-12-12 Git Quiz\|2026-12-12]] | 2 — Punk | 5.5 / 9 (61%) | none | `branch -m` + `origin/*` freshness cleared; fetch/pull, tags ✅; ff vs merge (5th miss, `--ff-only` read as force) + `branch -D` weakest |
| [[2026-12-10 Git Quiz\|2026-12-10]] | 2 — Punk | 6.5 / 9 (72%) | none | 4 cleared (`mv` status, branch/HEAD, new-file status, tags); fetch/pull + conflicts ✅; ff "creates a commit" + `fetch upstream`/`remote -v` + `push -u` weakest |
| [[2026-12-09 Git Quiz\|2026-12-09]] | 2 — Punk | 8.5 / 9 (94%) | none | Best yet (streak 1/2); right top-level cmds; `.gitignore` anchoring + conflict flow cleared; `mv` status ✅ at last; ff vs merge commit weakest |
| [[2026-12-08 Git Quiz\|2026-12-08]] | 2 — Punk | 4 / 9 (44%) | none | `.gitignore` + tracking ✅; `rm` status + `**` cleared; wrong top-level cmd (`git add tag`, `git add upstream`), branch/HEAD + `--ff-only` weakest |
| [[2026-12-07 Git Quiz\|2026-12-07]] | 2 — Punk | 6 / 9 (67%) | none | Merge/conflict/remotes block all ✅; `switch -c` cleared; `mv`/`rm` left column at last; tags + branch/HEAD weakest |
| [[2026-12-06 Git Quiz\|2026-12-06]] | 2 — Punk | 5.5 / 9 (61%) | none | First L2 session; remotes/tracking ✅; `mv`/`rm` columns (3rd time) + merge/conflict flow weakest |
| [[2026-12-05 Git Quiz\|2026-12-05]] | 1 — Street Kid | 8 / 9 (89%) | ⬆️ up to 2 | Streak 2/2 → Punk; 5 cleared incl. `show`/`log`; staged-column letters (`A`, `R`, `D`) weakest |
| [[2026-12-03 Git Quiz\|2026-12-03]] | 1 — Street Kid | 8 / 9 (89%) | none | Best yet (streak 1/2); diff pair cleared; `log`/`show` clean; `.gitignore` anchoring + `git mv` status weakest |
| [[2026-12-02 Git Quiz\|2026-12-02]] | 1 — Street Kid | 6.5 / 9 (72%) | none | `diff`/`--staged` ✅ at last; 7 cleared; `log`/`show` swap + `rm --cached` column weakest |
| [[2026-12-01 Git Quiz\|2026-12-01]] | 1 — Street Kid | 7 / 9 (78%) | none | `-h` + ` M` cleared; first ✅ on 4 items; `--staged` + `log`/`show` swap weakest |
| [[2026-11-30 Git Quiz\|2026-11-30]] | 1 — Street Kid | 6 / 9 (67%) | none | Deletions cleared; 6 items got a first ✅; diffs + `show` vs `diff` + dropped flags weakest |
| [[2026-11-28 Git Quiz\|2026-11-28]] | 1 — Street Kid | 5 / 9 (56%) | none | `branch -d` + deletions ✅; streak reset; selective staging + diff output + `git init` weakest |
| [[2026-11-27 Git Quiz\|2026-11-27]] | 1 — Street Kid | 7.5 / 9 (83%) | none | First ≥80% (streak 1/2); 3 cleared; `--staged` + `status -s` deletions + `branch -d` weakest |
| [[2026-11-26 Git Quiz\|2026-11-26]] | 1 — Street Kid | 7 / 9 (78%) | none | Diff pair ✅ at last; 4 cleared; `status -s` deletions + `log`/`show`/`HEAD~N` weakest |
| [[2026-11-25 Git Quiz\|2026-11-25]] | 1 — Street Kid | 7 / 9 (78%) | none | Best yet; `rm --cached` cleared, commit msg ✅; `status -s` on new files + diff swap weakest |
| [[2026-11-24 Git Quiz\|2026-11-24]] | 1 — Street Kid | 6.5 / 9 (72%) | none | Diff pairs + `status -s` ✅ (cleared); `show` vs `diff` and one-change-per-commit weakest |
| [[2026-11-23 Git Quiz\|2026-11-23]] | 1 — Street Kid | 6.5 / 9 (72%) | none | Staging block all ✅; diff direction + commit msgs weakest |
| [[2026-11-21 Git Quiz\|2026-11-21]] | 1 — Street Kid | 4.5 / 9 (50%) | none | Up from 39%; staging commands weakest |
| [[2026-11-20 Git Quiz\|2026-11-20]] | 1 — Street Kid | 3.5 / 9 (39%) | none | First session; diffs weakest |
