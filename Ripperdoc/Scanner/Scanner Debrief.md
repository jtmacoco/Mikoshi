---
title: Scanner Debrief
source: "[[Scanner]]"
tags: [ripperdoc, icebreaker, jacked-in]
created: 2026-12-05
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Scanner/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-19 Scanner Quiz]]

## Focus

1. Missed: "every / all" + small n → backtracking ❌ ✅ ❌
2. Missed: "connected groups" on a grid → flood fill ❌ 🟡
3. Missed: "fewest moves / minutes" → BFS shortest path 🟡 ❌ ✅ (one ✅ from clearing)

## Notes

### Missed: "every / all" + small n → backtracking
❌ ✅ ❌ · last slip: skipped "every valid order of 8 talks"

- **Clue:** "list **every** hand / order / subset / arrangement" plus a tiny `n` (≤ 20, often ≤ 10). Choose, recurse, undo. The noun changes (subsets, orders, hands), but "every" + small `n` doesn't.
- **Confusable:** "distinct" describes the input, so it isn't a hash set clue. Topo sort gives *one* order from directed rules. "Every" order means backtracking.

> [!question]- Self-check: place 6 guests around a table so no two rivals sit side by side. Return every seating.
> Backtracking: "every" + `n = 6`. Seat one guest at a time, prune rival neighbors, undo.

### Missed: "connected groups" on a grid → flood fill
❌ 🟡 · last slip: said the oil-field count "doesn't use BFS" (flood fill can be BFS)

- **Clue:** a grid of cells, and the question is about **connected groups**: count them, size them, or flip the ones that don't touch the border. DFS/BFS from each unvisited cell and mark what you reach.
- **Confusable:** BFS shortest path asks for the **fewest** steps. Flood fill only asks what's connected, and BFS or DFS both work. For "surrounded" problems, start the fill from the border.

> [!question]- Self-check: a satellite map of land and water. Mark every lake that doesn't touch the map's edge.
> Flood fill: connected water cells. Fill from the edge water first; whatever is left unmarked is an enclosed lake.

### Missed: "fewest moves / minutes" → BFS shortest path
🟡 ❌ ✅ · last slip: named BFS, but only gave "equal cost" after a follow-up

- **Clue:** "**fewest** moves / minimum minutes" where every move costs the same. The states can be grid cells, lock codes or words. BFS layer `d` = distance `d`. Many starting points at once → put them all in the queue first.
- **Confusable:** DFS and backtracking explore whole paths and don't promise the shortest one. Different move costs → Dijkstra (Level 5), not BFS.

> [!question]- Self-check: change one letter at a time from "cold" to "warm", with every step a real word. What's the fewest number of steps?
> BFS shortest path: "fewest" + each change costs the same; words are the nodes.

### Missed: "A needs B" + return an order → topo sort
❌ · last slip: said "DFS through the graph", then skipped

- **Clue:** one-way "A needs B first" pairs (prerequisites, recipes, builds), and the question asks for a **valid order** or "is it possible?". Kahn's: start from in-degree 0, peel them off. Leftover nodes = cycle.
- **Confusable:** plain DFS only visits. To get an order you need post-order + reverse, which *is* topo sort, so name it. Union-find ignores direction.

> [!question]- Self-check: packages list which other packages they depend on. Print an install order, or report a circular dependency.
> Topo sort: directed "depends on" + return an order; leftover nodes mean a cycle.

### Loop in a two-way graph → union-find, not fast & slow
❌ · last slip: picked fast & slow for the extra cable in a server tree

- **Clue:** **two-way** edges, a tree plus one extra edge, "which edge makes the loop?". Union each edge; the first one whose ends already share a root is the extra one.
- **Confusable:** fast & slow needs exactly **one next** per node (`f(x)`, a linked list). A graph node with several two-way edges has no single path to chase.

> [!question]- Self-check: roads between towns are added one at a time. Report the first road that connects two towns that were already reachable from each other.
> Union-find: undirected edges arriving + "already connected" check.

### Missed: "can you reach" + jump range → greedy
❌ ✅ · last slip: said "take the step closest to the end" (right pattern, wrong mechanic)

- **Clue:** each spot gives a range you can jump from it, and the question is "can you reach the end?" (or the fewest jumps). Track the farthest reach in one pass. Don't pick steps.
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

- "Gets stuck in a loop" + O(1) space → fast & slow (Floyd's) · cleared 2026-12-19
- Fast & slow in disguise: array values point to indices → hidden linked list, Floyd's · cleared 2026-12-18
- Heap vs sort: top k with k ≪ n → min-heap of size k, O(n log k) · cleared 2026-12-13
- Many range queries → prefix sum, O(1) per query · cleared 2026-12-13
- Tree DFS vs BFS: "per layer" → BFS · cleared 2026-12-13
- "Longest substring" → contiguous → sliding window · cleared 2026-12-12
- Two pointers vs sliding window · cleared 2026-12-09
- Hash set vs two pointers: "in order" ≠ sorted · cleared 2026-12-09
- `n ≤ 5 000` → O(n²) is fine · cleared 2026-12-09
- Stack: give the clue (most recent / nesting) · cleared 2026-12-08

## Links

- ⬆ [[Scanner]]
- [[Mikoshi/Ripperdoc/Scanner/Quiz|Quiz]]: the live Review Queue · [[Pattern Codex]]
