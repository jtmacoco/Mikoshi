---
title: Quiz
source: "[[Scanner]]"
tags: [ripperdoc, icebreaker, jacked-in]
created: 2026-12-05
---

# Scanner Quiz

Leetcode pattern recognition: no solving, just name the pattern and the clue. Claude follows [[Mikoshi/Ripperdoc/Scanner/CLAUDE|CLAUDE.md]] to run sessions and updates this note after each one.
Study your level in [[Pattern Codex]], review [[Scanner Debrief]], then say **"jack in scanner"**.

---

## Current Status

| Field | Value |
|---|---|
| Current level | 3 — Merc |
| Sessions at this level | 10 |
| Streak (≥80%) | 0 |
| Streak (<50%) | 1 |
| ⚡ Preview hits at level | 9 |
| Total sessions | 18 |
| Last session | [[2026-12-30 Scanner Quiz]] (44%) |

| Say | Runs |
|---|---|
| "jack in scanner" | Full mix at current level |
| "jack in scanner <pattern>" | Focus on one pattern and the ones it gets confused with (e.g. "sliding window") |
| "jack in scanner rewind" | Only problems you've already solved in [[Leetcode]] |

---

## Review Queue

Patterns or confusions I missed. An item clears after 3 ✅ in separate sessions, with the third at least 7 days after the second.

| Pattern / Confusion | Level | Times missed | ✅ since | Last seen |
|---|---|---|---|---|
| "Fewest / first to arrive" → BFS, not DFS | 3 | 13 | 0 | 2026-12-30 |
| Missed: `n ≤ 20` → state the O(2ⁿ) budget | 3 | 5 | 1 | 2026-12-30 |
| "Every node you can reach" → DFS/BFS, not backtracking | 3 | 4 | 0 | 2026-12-30 |
| Loop in a two-way graph → union-find, not fast & slow | 3 | 4 | 2 | 2026-12-28 |
| "Minimum" alone isn't a greedy clue → name the safe local choice | 3 | 3 | 0 | 2026-12-30 |
| Topo sort vs union-find: one-way "needs" → topo sort | 3 | 3 | 2 | 2026-12-30 |
| Missed: "every / all" + small n → backtracking | 3 | 3 | 2 | 2026-12-30 |
| Missed: "connected groups" on a grid → flood fill | 3 | 3 | 2 | 2026-12-30 |
| "Loop" in the story isn't a union-find clue → look at the question | 3 | 1 | 0 | 2026-12-30 |
| "Equal split" + small values → subset sum DP, not greedy | 4 | 1 | 2 | 2026-12-30 |

### Parked

Queue overflow. Not quizzed, not cleared. Returns when the queue has room, most-missed first.

| Pattern / Confusion | Level | Times missed | ✅ since | Last seen |
|---|---|---|---|---|

---

## Syllabus

Each level adds new patterns; all earlier ones stay in the mix.

### Level 1 — Street Kid · The core five
- Hash map / set: seen-before, counting, unsorted pair sum
- Two pointers: sorted arrays, palindromes, in-place
- Sliding window: contiguous subarray or substring, at most k
- Binary search: sorted, first/last, O(log n)
- Stack: brackets, nesting, most recent
- Reading `n` → time budget (the constraints table in the Codex)
- Multiple choice allowed (about half the questions)

### Level 2 — Punk · Structure patterns
- Heap / top K
- Intervals (sort by start)
- Prefix sum (plus hash map for "sum equals k")
- Fast & slow pointers
- Tree DFS vs BFS

### Level 3 — Merc · Search and choices
- Graph BFS/DFS, grid flood fill (islands)
- BFS for shortest path in an unweighted graph or grid
- Backtracking: all subsets, permutations, combinations
- Greedy: a local choice that never needs undoing
- Topological sort: prerequisites, ordering
- Union-find: connected components, redundant edge

### Level 4 — Netrunner · Dynamic programming
- How to spot DP: "number of ways", "min/max cost", choices that overlap, recursion that repeats work
- 1D DP (climbing stairs, house robber, decode ways)
- 2D / grid DP (unique paths, min path sum)
- Knapsack / subset sum (partition, coin change)
- String DP: LCS, edit distance, palindromic substrings
- Greedy vs DP: when greedy breaks

### Level 5 — Fixer · Specialist tools
- Monotonic stack / deque: next greater element, sliding window max
- Trie: prefix search, word dictionaries
- Bit manipulation: single number, counting bits, XOR tricks
- Binary search on the answer: "minimum capacity / speed such that…"
- Dijkstra: weighted shortest path

### Level 6 — Legend · Combos and disguises
- Binary search + greedy check
- Bitmask DP (`n ≤ 20`)
- Heap + greedy (task scheduling), BFS + bitmask state
- Disguised problems: a graph hiding in a string or word puzzle, an interval problem hiding in a schedule
- "Which of two approaches is better here, and why?"

---

## Session Log

Newest first. Full details live in [[Scanner Results]].

| Date | Level | Score | Change | Note |
|---|---|---|---|---|
| [[2026-12-30 Scanner Quiz]] | 3 | 4 / 9 (44%) | none | Backtracking with the 2ⁿ budget, topo sort, union-find and flood fill solid; "smallest number of trades" called topo sort; Gas Station and "everyone interviewed" called union-find; "fewest cameras" called BFS, not greedy; ⚡ knapsack DP ✅ |
| [[2026-12-29 Scanner Quiz]] | 3 | 4.5 / 9 (50%) | none | Union-find, Course Schedule and greedy closest fit solid; fewest-steps questions called topo sort, union-find and backtracking; "never loaded from main" called topo sort; budget left out again; ⚡ string DP ✅ |
| [[2026-12-28 Scanner Quiz]] | 3 | 6 / 9 (67%) | none | Topo sort, flood fill, union-find, greedy reach and heap solid; "how many vouchers" called union-find; budget left out again; "min stops" on a line called BFS, not greedy; "never get into" called backtracking; ⚡ grid DP ✅ |
| [[2026-12-27 Scanner Quiz]] | 3 | 6 / 9 (67%) | none | Topo sort right again; intervals, flood fill and Clone Graph solid; "min presses" called greedy and "how many evenings" called union-find, both BFS; budget left out (n!); greedy without the safe choice; ⚡ 1D DP ✅ |
| [[2026-12-26 Scanner Quiz]] | 3 | 6.5 / 9 (72%) | none | First ✅ on stating the 2ⁿ budget; flood fill, backtracking, union-find and greedy change solid; "how quickly" called greedy; one-way "locked until" called union-find again; "every reachable station" called backtracking; ⚡ subset sum ✅ |
| [[2026-12-24 Scanner Quiz]] | 3 | 6.5 / 9 (72%) | none | Second ✅ in a row on two-way → union-find; flood fill and backtracking solid; one-way "needs" called union-find; "how soon" missed in the odd one out; 2ⁿ budget left out again; ⚡ greedy over subset sum |
| [[2026-12-21 Scanner Quiz]] | 3 | 5.5 / 9 (61%) | none | Topo sort, greedy reach and topo vs union-find cleared; two-way "already connected" called greedy; "first to arrive" called DFS; board words and forests named DFS without the undo or the group clue; ⚡ 4 |
| [[2026-12-20 Scanner Quiz]] | 3 | 7.5 / 9 (83%) | none | Fewest → BFS cleared; first ✅ on topo sort, flood fill and backtracking; two-way loop called fast & slow again (Q6, Q9); ⚡ 3/3 |
| [[2026-12-19 Scanner Quiz]] | 3 | 4.5 / 9 (50%) | none | "Loop" → fast & slow cleared; first ✅ on fewest → BFS and reach → greedy; topo sort, flood fill and backtracking skipped; extra two-way edge called fast & slow |
| [[2026-12-18 Scanner Quiz]] | 3 | 5.5 / 9 (61%) | none | First Merc session; union-find and fast & slow solid, "values → indices" cleared; "fewest" → BFS missed twice; backtracking and greedy missed |
| [[2026-12-13 Scanner Quiz]] | 2 | 8.5 / 9 (94%) | ⬆️ up to 3 | Heap vs sort, range queries and per-layer BFS cleared; fast & slow named "two pointers" on a hidden loop; ⚡ topo sort over union-find |
| [[2026-12-12 Scanner Quiz]] | 2 | 8 / 9 (89%) | none | First ✅ on all four review items, k ≪ n after a follow-up; "longest substring" cleared; missed fast & slow disguised in an array (odd one out) |
| [[2026-12-10 Scanner Quiz]] | 2 | 6.5 / 9 (72%) | none | Intervals solid; fast & slow skipped; range queries and per-layer clues missed; heap vs sort again |
| [[2026-12-09 Scanner Quiz]] | 1 | 8.5 / 9 (94%) | ⬆️ up to 2 | Three review items cleared; odd one out without a clue; ⚡ sort over heap again |
| [[2026-12-08 Scanner Quiz]] | 1 | 9 / 9 (100%) | none | Perfect; stack + sorted-pair items cleared; ⚡ picked sort over heap |
| [[2026-12-07 Scanner Quiz]] | 1 | 7 / 9 (78%) | none | Two pointers on unsorted data twice ("in order" ≠ sorted); stack clue given |
| [[2026-12-06 Scanner Quiz]] | 1 | 7 / 9 (78%) | none | Clue left off twice (stack, sorted pair); misread `n ≤ 5 000` |
| [[2026-12-05 Scanner Quiz]] | 1 | 6.5 / 9 (72%) | none | Two pointers vs window; stack used as a fallback guess |
