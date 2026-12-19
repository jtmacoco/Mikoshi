---
title: Scanner Debrief
source: "[[Scanner]]"
tags: [ripperdoc, icebreaker, jacked-in]
created: 2026-12-05
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Scanner/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-18 Scanner Quiz]]

## Focus

1. Missed: "fewest moves / minutes" → BFS shortest path 🟡 ❌
2. Missed: "gets stuck in a loop" + O(1) space → fast & slow ❌ ✅ 🟡 ✅ (one ✅ from clearing)
3. Topo sort vs union-find: undirected + components → union-find ❌ ✅ (one ✅ from clearing)

## Notes

### Missed: "fewest moves / minutes" → BFS shortest path
🟡 ❌ · last slip: picked backtracking for a lock because it said "combinations"

- **Clue:** "**fewest** moves / minimum minutes" where every move costs the same. The states can be grid cells, lock codes or words. BFS layer `d` = distance `d`. Many starting points at once → put them all in the queue first.
- **Confusable:** DFS and backtracking explore whole paths and don't promise the shortest one. Words like "combination" describe the state, not the task.

> [!question]- Self-check: change one letter at a time from "cold" to "warm", with every step a real word. What's the fewest number of steps?
> BFS shortest path: "fewest" + each change costs the same; words are the nodes.

### Missed: "gets stuck in a loop" + O(1) space → fast & slow
❌ ✅ 🟡 ✅ · last slip: said "two pointers", named fast & slow only after a follow-up

- **Clue:** each value decides the next one (`x → f(x)`), the question is "does it repeat / how long is the loop?", and it's O(1) space. That's Floyd's: slow does 1 step, fast does 2.
- **Confusable:** plain two pointers means two positions in an array moving at the same pace. Here the **speed difference** is the trick, so say "fast & slow". A hash set works too, but it's O(n) space.

> [!question]- Self-check: a random number generator does `x = (x² + 1) mod m`. Does it ever cycle, and where does the cycle start? O(1) memory.
> Fast & slow (Floyd): next = f(current), "cycle", and O(1) memory rules out a seen-set.

### Missed: "every / all" + small n → backtracking
❌ · last slip: picked hash set because the cards were "distinct"

- **Clue:** "list **every** hand / arrangement / subset" plus a tiny `n` (≤ 20). Choose, recurse, undo.
- **Confusable:** "distinct" describes the input. It's not a seen-before check. Hash set is for lookups, not for generating options.

> [!question]- Self-check: return every way to split a 10-letter string into pieces that are all palindromes.
> Backtracking: "every way" + tiny n, so cut, recurse, undo.

### Missed: "can you reach" + jump range → greedy
❌ · last slip: picked prefix sum, treating the boosts like a running total

- **Clue:** each spot gives a range you can jump from it, and the question is "can you reach the end?" (or the fewest jumps). Track the farthest reach in one pass.
- **Confusable:** the ranges don't add up, so prefix sum doesn't apply. DP works but takes O(n²) when greedy takes O(n).

> [!question]- Self-check: platforms in a row, and from platform `i` you can leap up to `h[i]` ahead. Can you get from the first to the last?
> Greedy: keep `reach = max(reach, i + h[i])`. It's stuck if `i > reach`.

### Topo sort vs union-find: undirected + components → union-find
❌ ✅ · last slip: picked topo sort for two-way cables and "how many networks"

- **Clue:** **two-way** edges arriving one at a time, plus "how many groups / are these connected?". Each edge is a `union(a, b)`. The count drops by 1 whenever a union joins two groups.
- **Confusable:** topo sort needs **directed** edges and answers "in what order?". Prerequisites are one-way, not two-way.

> [!question]- Self-check: friend requests come in as pairs (a, b). After each one, how many separate friend circles are there?
> Union-find: undirected pairs arriving one at a time + count components.

## Parked

_Empty._

## Cleared

- Fast & slow in disguise: array values point to indices → hidden linked list, Floyd's · cleared 2026-12-18
- Heap vs sort: top k with k ≪ n → min-heap of size k, O(n log k) · cleared 2026-12-13
- Many range queries → prefix sum, O(1) per query · cleared 2026-12-13
- Tree DFS vs BFS: "per layer" → BFS · cleared 2026-12-13
- "Longest substring" → contiguous → sliding window · cleared 2026-12-12
- Two pointers vs sliding window · cleared 2026-12-09
- Hash set vs two pointers: "in order" ≠ sorted · cleared 2026-12-09
- `n ≤ 5 000` → O(n²) is fine · cleared 2026-12-09
- Stack: give the clue (most recent / nesting) · cleared 2026-12-08
- Sorted + pairs + O(1) space → two pointers · cleared 2026-12-08

## Links

- ⬆ [[Scanner]]
- [[Mikoshi/Ripperdoc/Scanner/Quiz|Quiz]]: the live Review Queue · [[Pattern Codex]]
