---
title: Scanner Debrief
source: "[[Scanner]]"
tags: [ripperdoc, icebreaker, jacked-in]
created: 2026-12-05
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Scanner/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-29 Scanner Quiz]]

## Focus

1. "Fewest / first to arrive" → BFS, not DFS 🟡 ❌ ✅ ✅ ❌ ✅ ❌ ❌ ❌ ❌ ❌ ❌ ❌ ❌
2. Missed: `n ≤ 20` → state the O(2ⁿ) budget 🟡 🟡 ✅ 🟡 🟡 🟡
3. Loop in a two-way graph → union-find, not fast & slow ❌ ❌ 🟡 ❌ ✅ ✅ ✅ ✅ (one ✅ from clearing, from 2026-12-31)

## Notes

### "Fewest / first to arrive" → BFS, not DFS
🟡 ❌ ✅ ✅ ❌ ✅ ❌ ❌ ❌ ❌ ❌ ❌ ❌ ❌ · last slip: fewest metro tokens called union-find, because tracks go both ways

- **Clue:** "how soon", "how many minutes / steps until …", "first to reach", "fewest moves", and every move costs the same. Many starting points → all of them go in the queue at the start (multi-source).
- **Confusable:** union-find and DFS say *whether* you get there, not *how soon*. "Goes both ways" only describes the edges. Topo sort gives an *order*, and backtracking lists *every* way.
- Read the **question** before the edges: "how many steps / tokens / presses" → BFS.

> [!question]- Self-check: friends pass a note only to people they know, both ways. How few hand-offs from Ana to Zed?
> BFS: fewest equal-cost steps. "Both ways" only describes the edges.

### Missed: `n ≤ 20` → state the O(2ⁿ) budget
🟡 🟡 ✅ 🟡 🟡 🟡 · last slip: named backtracking for 20 plus/minus dials, left out O(2ⁿ)

- **Clue:** `n ≤ 20` → 2ⁿ ≈ 10⁶, fine. `n ≤ 10–12` → n! is fine. Options per item, to the power of `n`. Say it first, then the pattern.
- **Confusable:** a constraints question isn't answered by the pattern alone. The budget *is* the answer, and it justifies the pattern.

> [!question]- Self-check: list every set of songs that fits on a tape, `n ≤ 20`. Budget and pattern?
> O(2ⁿ), about 1 million sets → backtracking. Each song is in or out.

### Loop in a two-way graph → union-find, not fast & slow
❌ ❌ 🟡 ❌ ✅ ✅ ✅ ✅ · last slip: "can the rides already reach each other" read as greedy reach

- **Clue:** **two-way** edges, a tree plus one extra edge, "is this edge wasted / already connected?". Union each edge. If both ends already share a root, that's the extra edge.
- **Confusable:** fast & slow needs exactly **one next** per node. Greedy "reach" needs a jump range from each spot. "Already connected" is about groups, so neither fits.
- Before picking: does each node have one next? Is there a range to jump? No to both → union-find.

> [!question]- Self-check: two-way roads open one at a time between towns. After each one, say whether it connected two towns that were already linked.
> Union-find: undirected edges arriving + "already in the same group?".

### "Every node you can reach" → DFS/BFS, not backtracking
🟡 ✅ ❌ ❌ · last slip: "files never loaded from `main`" called topo sort

- **Clue:** "every place you **can (or can never) get to**": visit each node once and mark it for good. O(V + E), fine for big graphs.
- **Confusable:** backtracking lists every **combination or path**, undoing choices as it goes. Topo sort gives an **order**, and one-way links alone don't ask for one.

> [!question]- Self-check: one leaked password opens an account, which holds passwords to others. Which of 10⁵ accounts stay safe?
> Graph DFS/BFS: mark every reachable account, and the rest are safe.

### Topo sort vs union-find: one-way "needs" → topo sort
❌ ✅ ✅ ❌ ❌ ✅ ✅ ✅ · last slip: "skill b is locked until a" called union-find

- **Clue:** "x **needs** y", "before", "locked until", "depends on": the link goes **one way**. Asked for an order, or whether everything can be finished → topo sort.
- **Confusable:** union-find ignores direction, so it sees a loop where there's only a shared dependency. Use it for **two-way** links and groups.

> [!question]- Self-check: some recipes use other recipes as ingredients. Can every recipe be made?
> Topo sort: "uses" is a one-way dependency, and a cycle means no.

### Missed: "every / all" + small n → backtracking
❌ ✅ ❌ ✅ 🟡 ✅ ✅ ✅ ✅ ✅ · last slip: board words called flood fill, missing the unmark step

- **Clue:** "list **every** subset / order / word / arrangement" + a tiny `n` (or a tiny board). Choose, recurse, **undo**. On a grid, "no cell reused *in the same word*" means you unmark the cell on the way back.
- **Confusable:** flood fill marks a cell once and never frees it, which works for groups but not for paths. Topo sort gives *one* order. "Every" order means backtracking.

> [!question]- Self-check: on a 5 × 5 maze, list every path from the top-left to the bottom-right that never steps on the same cell twice.
> Backtracking: "every path" + a tiny grid. Mark, recurse, unmark.

### Missed: "connected groups" on a grid → flood fill
❌ 🟡 ✅ 🟡 ✅ ✅ ✅ · last slip: said "check every possible path" for the biggest forest

- **Clue:** a grid of cells and a question about **connected groups**: count them, size them (biggest one), or flip the ones that don't touch the border. Fill from each unvisited cell and **mark it for good**.
- **Confusable:** "every path" is backtracking, which is exponential on a big grid. Flood fill visits each cell once. BFS shortest path is for **fewest** steps.

> [!question]- Self-check: a parking-lot map of taken and free spots. What's the largest block of free spots that share sides?
> Flood fill: connected free cells. Size each group once, keep the max.

### "Minimum" alone isn't a greedy clue → name the safe local choice
🟡 🟡 ✅ · last slip: "min number of stops" along one road called BFS

- **Clue:** a pick that never needs undoing. Charging stops on one road: ride to the furthest station in range. If the input is unsorted, **sort first**.
- **Confusable:** ask "minimum *what*?" Moves with no obviously safe one → BFS. A safe pick every time → greedy. If the pick can backfire → DP.

> [!question]- Self-check: talks with start and end times, one room. What's the most talks you can fit?
> Greedy: sort by end time and always take the talk that ends first. It leaves the most room for the rest.

### "Equal split" + small values → subset sum DP, not greedy
❌ ✅ · last slip: picked greedy, always giving to the sibling with less · ⚡ preview

- **Clue:** pick items to hit an **exact total** (half the sum), and the **values are small**. O(n · target).
- **Confusable:** greedy breaks on `3, 3, 2, 2, 2`: it ends at 7 and 5, but 6 and 6 is possible. Backtracking is 2ⁿ, too slow for `n = 200`.

> [!question]- Self-check: 100 weights of 1 to 50 kg. Can some of them add up to exactly 900 kg?
> Subset sum DP: exact target + small values.

## Parked

_Empty._

## Cleared

- "A needs B" + return an order → topo sort · cleared 2026-12-21
- "Can you reach" + jump range → greedy, track the farthest reach · cleared 2026-12-21
- "Gets stuck in a loop" + O(1) space → fast & slow (Floyd's) · cleared 2026-12-19
- Fast & slow in disguise: array values point to indices → hidden linked list, Floyd's · cleared 2026-12-18
- Heap vs sort: top k with k ≪ n → min-heap of size k, O(n log k) · cleared 2026-12-13
- Many range queries → prefix sum, O(1) per query · cleared 2026-12-13
- Tree DFS vs BFS: "per layer" → BFS · cleared 2026-12-13
- "Longest substring" → contiguous → sliding window · cleared 2026-12-12
- Two pointers vs sliding window · cleared 2026-12-09

## Links

- ⬆ [[Scanner]]
- [[Mikoshi/Ripperdoc/Scanner/Quiz|Quiz]]: the live Review Queue · [[Pattern Codex]]
