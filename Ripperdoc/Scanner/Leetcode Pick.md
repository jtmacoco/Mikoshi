---
title: Leetcode Pick
description: Pick my next LeetCode problem from my Scanner weak spots and what I've already solved
argument-hint: "[easy | medium | hard]"
source: "[[Scanner]]"
tags: [ripperdoc, icebreaker, command]
created: 2026-12-27
---

Find me one good LeetCode problem to solve next. Paths are from the vault root. This command is read-only: don't edit or create any notes.

Arguments: $ARGUMENTS

## 1. Read my Scanner quizzes

- `Ripperdoc/Scanner/Quiz.md`: Current Status, Review Queue and Syllabus.
- The 3 newest notes in `Ripperdoc/Scanner/Results/` (not `Scanner Results.md`).

Rank my weak patterns: most missed first, fewest ✅ since, then most recent miss. For a confusion ("X, not Y"), the pattern to practice is the correct one, X.

## 2. Read what I've solved

Frontmatter is enough, don't open every note:

`grep -HE '^(status|difficulty|tags):|^  - ' ICEbreaker/Leetcode/[0-9]*.md`

- The problem number is at the start of the file name. Any problem with a note counts as seen.
- Count solved problems per pattern. `dp` = `dynamic-programming`, `hashtable` = `hash-table`, `bst` = `trees`. `graph` covers several patterns (flood fill, BFS shortest path, topo sort, union-find), so use the "Your problems" column in `Ripperdoc/Scanner/Pattern Codex.md` and the title to split it.

## 3. Ask the difficulty

If the arguments already say easy, medium (med) or hard, use that. Otherwise ask with AskUserQuestion: Easy, Medium or Hard. Wait for my answer.

## 4. Pick the problem

- Main pattern: my weakest one that has a good problem at that difficulty. Break ties toward the pattern I've solved the fewest of.
- Stay at my Scanner level or below. A problem may mix in a second pattern if I've already solved problems with it.
- Never pick a problem that has a note, except one marked `status: unsolved` that fits. If you pick one of those, say I already started it.
- Prefer well-known interview problems. No premium-only problems.
- Check the number, title, difficulty, link and that it's free with a web search. Don't trust memory. If you can't confirm them, say so.

## 5. Show it

Don't spoil the pattern: spotting it is the practice. Don't name it, hint at it or say which weak spot it targets.

- **Number, title, difficulty** and the link
- One or two sentences on the problem, in your own words
- "Name the pattern and the clue before you code."

Then stop. After that:

| I say | Do |
|---|---|
| a pattern guess | Grade it ✅ / 🟡 / ❌ with the clue, and say why you picked this problem. No solution |
| "hint" | One small nudge, not the pattern name |
| "why" | Reveal the pattern and which weak spot it targets |
| "another" | A different problem at the same difficulty, not one already shown in this chat |

Only give a solution if I ask for one. When I start a note, it uses `Templates/Template-Leetcode.md` in `ICEbreaker/Leetcode/`.
