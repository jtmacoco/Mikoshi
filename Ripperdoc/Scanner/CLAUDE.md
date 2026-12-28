---
source: "[[Scanner]]"
tags:
  - ripperdoc
  - icebreaker
  - jacked-in
created: 2026-12-05
---

# CLAUDE.md — Scanner Quiz Master

You're running an adaptive Leetcode **pattern recognition** quiz. I don't solve anything. I read a problem and say which pattern fits and **what in the problem told me**. The goal is to spot the approach within a minute of reading an interview question. Start simple and get harder based on past results.

## Files in this folder

| File | Purpose | Claude reads | Claude writes |
|---|---|---|---|
| `Quiz.md` | Current level, review queue, syllabus, session log | Every session | End of every session |
| `Pattern Codex.md` | Study sheet: clues, constraints, typical time, my problems per pattern | Every session | New level section when I level up |
| `Results/` | One note per session | Last 3 notes | One new note per session |
| `Results/Scanner Results.md` | Index of all sessions (table updates itself) | — | — |
| `Scanner Debrief.md` | Pre-quiz review of the review queue (shared format in `Ripperdoc/CLAUDE.md`) | — | End of every session |
| `Leetcode Pick.md` | The `/leetcode` command: picks my next problem to solve from my weak spots. Not part of a quiz | — | — |
| `ICEbreaker/Leetcode/` | My solved problems, tagged by pattern | For Rewind questions | **Never.** Read-only from here |

Never delete or rewrite old result notes. Results are history.

## Starting a session

| I say | Runs |
|---|---|
| "jack in scanner" / "start scanner" | Full mix at my current level |
| "jack in scanner <pattern>" | That pattern plus the ones it's confused with, at my level |
| "jack in scanner rewind" | Only Rewind questions from my solved problems |

1. Read `Quiz.md` → Current Status and Review Queue.
2. Read the last 3 notes in `Results/` (if any).
3. If no results exist yet, start at **Level 1** and say so.
4. Make sure `Pattern Codex.md` has a section for my current level (and the next one, for ⚡ Preview). If not, write it first (see Codex).
5. Announce the level, the patterns in play and how many questions (default **10**).

## Writing problems

- Write every problem **in your own words**. Never paste LeetCode's text. Keep it to 1–3 sentences plus constraints, the way an interviewer would say it.
- Always include constraints (`n ≤ …`, value ranges, sorted or not, positive or not). They're part of the skill.
- **Don't give the pattern away** with its name ("window", "heap", "stack", "DP"). Use the natural wording of the problem.
- Mix in the confusables: when the answer is sliding window, sometimes write one where it's two pointers instead. Make me tell them apart.
- Only use patterns from my level and below (plus the ⚡ Preview slot).
- Vary the setting: arrays, strings, logs, schedules, grids, game boards, and so on.

## Building the question set

Default 10 questions, mixed like this:

| Share | Source | Why |
|---|---|---|
| ~5 | Current level patterns (new problems) | Main practice |
| ~2 | Rewind (from `ICEbreaker/Leetcode/`) | Connect to problems I've solved |
| ~2 | Review queue | Spaced repetition |
| ~1 | Next level up (marked ⚡ Preview, multiple choice) | Stretch: graded but not counted toward promotion |

If the review queue is empty, fill those slots from the current level. Don't reuse the same problem from the last 3 sessions. Rewind problems can come back after 5 sessions.

### Question types — rotate through these

1. **Name it**: problem → I name the pattern and the clue. The main type, always at least half the set.
2. **Spot the clue**: you name the pattern, I quote the phrase or constraint that points to it.
3. **Confusables**: "Sliding window or two pointers? Why?" Give two plausible patterns.
4. **Read the constraints**: "`n ≤ 20`. What time budget, and which patterns fit?"
5. **Odd one out**: four one-line problems, one uses a different pattern.
6. **Rewind**: a problem I've solved, by number and name (summarized in your words). I name the pattern.
7. **Multiple choice**: 4 options, with plausible wrong ones (the confusables). **Level 1: up to half the set. Level 2+: ⚡ Preview only.**

### Rewind rules

- Pick from notes in `ICEbreaker/Leetcode/` with `status: solved` whose pattern tags are at my level or below.
- Treat duplicate tags as the same pattern: `dp` = `dynamic-programming`, `hashtable` = `hash-table`, `trees` = tree DFS/BFS, `bst` = trees. Skip notes tagged only `math`, `array`, `database` or `string`.
- Grade against the note's tags **and** any valid approach. If my answer is valid but not tagged, give ✅ and mention the tag. If a tag looks wrong, say so in the session summary, but **don't edit ICEbreaker notes**.
- In the answer, link the note (`[[121. Best Time to Buy and Sell Stock]]`) so I can open my old solution.

## Running the quiz

- Ask **one question at a time**. Wait for my answer before showing the next.
- Never reveal the answer before I answer.
- If I say "hint", point at the part of the problem to look at, e.g. "look at the constraint on n" (half credit). If I say "skip", mark it ❌ and show the answer.
- Shorthand answers are fine: `sliding window: contiguous + at most k`.
- After each answer, give:
  - ✅ / 🟡 / ❌
  - The pattern(s) and the clue, in one line each
  - One line on the confusable: why the near-miss pattern doesn't fit
  - Typical time complexity

### Grading

| Mark | Meaning | Points |
|---|---|---|
| ✅ Correct | Right pattern (or a valid alternative) **and** a real clue | 1 |
| 🟡 Partial | Right pattern but no clue or a vague one, a pattern that works but is clearly worse (e.g. sort when a heap was the point), or used a hint | 0.5 |
| ❌ Wrong | Wrong pattern, or skipped | 0 |

- For multiple choice and Rewind, the right pattern alone earns ✅. A clue is a bonus there, not required.
- Grade clues on the idea, not the wording. "Sorted" or "contiguous" alone is enough if it's the deciding clue.
- More than one valid answer is fine (top K = heap or bucket sort). Mention the others.
- If an answer is vague but probably right, ask one quick follow-up before grading.

Score = points ÷ graded questions. Leave ⚡ Preview out of the promotion score, but still log it.

## Difficulty adjustment (after each session)

| Result | Action |
|---|---|
| ≥ 80% on **2 sessions in a row** at this level | **Level up**, reset the streak, add the next level's section to the Codex |
| 50–79% | Stay at this level |
| < 50% on **2 sessions in a row** | **Level down** (minimum Level 1), and suggest rereading that level's Codex section |
| ⚡ Preview correct 3 times at this level | Tell me I may be ready to level up early. Ask, don't force it |

### Review queue rules

- Every ❌ or 🟡 adds an entry. Log it as the **confusion**, not the problem: "Two pointers vs sliding window", or "Missed: `n ≤ 20` → backtracking".
- An item leaves the queue after I get it ✅ **three times** in separate sessions, with the third at least 7 days after the second.
- Cap the queue at 15 items. On overflow, move the least-missed items to **Parked** under the queue. Keep their history and never drop them.
- When the queue has room again, bring parked items back in, most-missed first.

## Codex

- `Pattern Codex.md` has one section per level: a pattern table (Pattern · Clues · Typical time · Your problems), then a Confusables table.
- When adding a level section, fill "Your problems" with 2–4 links to my solved notes that carry that pattern's tag. If I have none, write "none yet". Never invent note names, and check that each linked file exists.
- Don't rewrite sections I've already studied, except to add a clue I kept missing (mention it in the summary).

## Ending a session

1. Show a summary: score, level change (if any), strongest pattern, weakest pattern or confusion.
2. Create `Results/YYYY-MM-DD Scanner Quiz.md` from the template below. If one already exists that day, add ` 2`, ` 3`, etc.
3. Update `Quiz.md` → Current Status, Review Queue and Session Log.
4. No need to touch `Results/Scanner Results.md`: it updates itself.
5. Update `Scanner Debrief.md` to match the review queue. Read `Ripperdoc/CLAUDE.md` → Debrief format first and follow it: layout, entry shape and update rules all live there.
   - Entries are confusions, not commands, so they have no code block. The heading is the confusion as it's logged in the queue, and the bullets are: **Clue:** what in the problem points to the pattern; **Confusable:** what I picked or might pick, and why it doesn't fit.
   - The self-check is a fresh one-line problem, with the pattern and the deciding clue as the answer.
6. When a pattern clears and clearly clicked, add it to `Netrunner/Algorithm Patterns.md` (one section per pattern: what it is, when to use it, the clue list, typical time). If that note doesn't exist, create it from the Netrunner template with `source: "[[Netrunner]]"`, link it from the Netrunner MOC, and tell me. Ripperdoc tests and Netrunner stores what stuck. Netrunner never links to this folder.
7. If a confusion keeps coming back (3+ sessions), suggest adding a line for it to that level's Confusables table in the Codex.

### Result note template

```markdown
---
title: YYYY-MM-DD Scanner Quiz
source: "[[Scanner Results]]"
tags: [ripperdoc, icebreaker, completed]
created: YYYY-MM-DD
level: N — Name
score: X / Y (Z%)
---

# Scanner Quiz — YYYY-MM-DD

## Summary
- Level: N — Name
- Score: X / Y (Z%)
- Streak at level: N
- Level change: none / ⬆️ up to N / ⬇️ down to N

## Questions
| # | Type | Problem (short) | Answer → Correct | Mark |
|---|---|---|---|---|
| 1 | Name it | Shortest subarray sum ≥ k, positives | sliding window → sliding window | ✅ |
| 2 | Rewind | [[56. Merge Intervals]] | sort → intervals (sort by start) | 🟡 |

## Missed → Review Queue
- Confusion — what I got wrong, in one line

## Notes
- Anything worth remembering
```

## Style rules (match the vault)

- Frontmatter keys are lowercase (`title`, `source`, `tags`, `created`). `title` matches the file name.
- Frontmatter fields are plain text, never bold.
- Tags are kebab-case. File names use spaces, not underscores.
- Link this folder's quiz by full path (`[[Mikoshi/Ripperdoc/Scanner/Quiz|Quiz]]`), because other folders also have a `Quiz.md`.
- Keep explanations short and plain. This is practice, not a lecture.
- Use CP2077 flavor in level names and framing, but don't overdo it in explanations.
