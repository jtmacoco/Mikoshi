---
title: Pattern Codex
source: "[[Scanner]]"
tags: [ripperdoc, icebreaker, jacked-in]
created: 2026-12-05
status: active
---

## Description

Study sheet for the [[Scanner]] quiz. For each pattern: the clues that give it away, the constraints it usually comes with, the time it usually takes, and problems you've already solved. Read the section for your level before you scan. A new section is added each time you level up.

## Notes

### How to scan a problem

1. **Shape of the input:** array, string, linked list, tree, graph, grid, intervals?
2. **What's asked:** count, longest/shortest, exists, all combinations, kth, min/max cost?
3. **Keywords:** sorted, contiguous, subarray, k, in-place, overlap, path…
4. **Constraints:** `n` tells you how fast the solution has to be (table below).
5. Name the pattern and say which clue gave it away.

### Constraints → time budget

| `n` up to | Budget | Usually means |
|---|---|---|
| 10–12 | O(n!) | Permutations, brute force |
| 20 | O(2ⁿ) | Backtracking, bitmask |
| 500 | O(n³) | Triple loop, interval DP |
| 5 000 | O(n²) | Double loop, 2D DP |
| 10⁵ – 10⁶ | O(n log n) or O(n) | Sort, heap, binary search, hash map, two pointers, sliding window |
| 10⁹ or more | O(log n) or O(1) | Binary search on the value, math |

---

### Level 1 — Street Kid

| Pattern | Clues | Typical time | Your problems |
|---|---|---|---|
| **Hash map / set** | "seen before", duplicates, count/frequency, anagram, "pair that sums to X" (unsorted), need O(1) lookups | O(n) | [[242. Valid Anagram]] · [[49. Group Anagrams]] · [[387. First Unique Character in a String]] |
| **Two pointers** | **sorted** array, pair/triplet, palindrome, "in-place", compare from both ends, merge two sorted lists | O(n) | [[167. Two Sum II - Input Array Is Sorted]] · [[283. Move Zeroes]] · [[3884. First Matching Character From Both Ends]] |
| **Sliding window** | **contiguous** subarray/substring, longest/shortest/max sum, "at most k", "without repeating" | O(n) | [[3. Longest Substring Without Repeating Characters]] · [[2958. Length of Longest Subarray With at Most K Frequency]] · [[3090. Maximum Length Substring With Two Occurrences]] |
| **Binary search** | **sorted**, "find first/last", "minimum X such that", O(log n) required, n or values up to 10⁹, a yes/no that flips once | O(log n) | [[704. Binary Search]] · [[278. First Bad Version]] · [[374. Guess Number Higher or Lower]] |
| **Stack** | matching brackets, nesting depth, "most recent", undo, evaluating expressions | O(n) | [[1614. Maximum Nesting Depth of the Parentheses]] · [[921. Minimum Add to Make Parentheses Valid]] |

#### Confusables

| This vs that | Tell them apart |
|---|---|
| Two pointers vs sliding window | Window = a **contiguous range** that grows and shrinks. Two pointers = two positions, often at opposite ends, on **sorted** data |
| Hash map vs two pointers (pair sum) | Unsorted → hash map. Sorted → two pointers (O(1) extra space) |
| Binary search vs two pointers | Looking for **one** position or value → binary search. Looking at **pairs** → two pointers |

---

### Level 2 — Punk

| Pattern | Clues | Typical time | Your problems |
|---|---|---|---|
| **Heap / top K** | "k largest/smallest/closest", "kth", a stream of numbers, merge k sorted lists, repeatedly take the min/max | O(n log k) | [[215. Kth Largest Element in an Array]] · [[973. K Closest Points to Origin]] · [[703. Kth Largest Element in a Stream]] |
| **Intervals** | intervals, meetings, ranges, start/end, "overlap", merge, rooms needed → **sort by start** first | O(n log n) | [[56. Merge Intervals]] · [[57. Insert Interval]] · [[435. Non-overlapping Intervals]] · [[253 Meeting Rooms II]] |
| **Prefix sum** | sum/product of a range i..j, many range queries, "subarray sum equals k" (prefix sum + hash map), "product except self" | O(n) | [[238. Product of Array Except Self]] |
| **Fast & slow pointers** | linked list cycle, middle of a list, "eventually repeats", find where a cycle starts | O(n), O(1) space | [[141. Linked List Cycle]] |
| **Tree DFS / BFS** | binary tree: depth, height, diameter, same/mirror, path sums → DFS recursion. "Level by level", nearest to the root → BFS with a queue | O(n) | [[104. Maximum Depth of Binary Tree]] · [[543. Diameter of Binary Tree]] · [[100. Same Tree]] · [[226. Invert Binary Tree]] |

#### Confusables

| This vs that | Tell them apart |
|---|---|
| Heap vs sort | Need only the top **k**, or the data streams in → heap. Need everything in order once → sort. **k ≪ n** (top 20 of 2 × 10⁶) → heap of size k, O(n log k) instead of O(n log n) |
| Sliding window vs prefix sum | Window works when values are **positive** (growing the window only ever adds). Negatives, or "sum equals k" → prefix sum + hash map |
| Tree DFS vs BFS | Answer depends on subtrees (height, diameter) → DFS. "Per level" or "closest" → BFS |

---

### Level 3 — Merc

| Pattern | Clues | Typical time | Your problems |
|---|---|---|---|
| **Graph DFS/BFS · flood fill** | grid of cells, "islands", "connected", regions, visit every reachable node, clone a graph | O(V + E), grid O(m·n) | [[200. Number of Islands]] · [[695. Max Area of Island]] · [[133. Clone Graph]] · [[417. Pacific Atlantic Water Flow]] |
| **BFS shortest path** | **fewest** steps/moves/minutes, unweighted grid or graph, spreads from many sources at once | O(V + E) | [[994. Rotting Oranges]] |
| **Backtracking** | "all" subsets/permutations/combinations, generate every valid…, `n ≤ 20` or smaller, place/undo choices | O(2ⁿ) or O(n!) | [[78. Subsets]] · [[46. Permutations]] · [[39. Combination Sum]] · [[79. Word Search]] |
| **Greedy** | best local choice never needs undoing, "can you reach", min jumps, sort then take, one pass keeping a best-so-far | O(n) or O(n log n) | [[55. Jump Game]] · [[45. Jump Game II]] · [[134. Gas Station]] |
| **Topological sort** | prerequisites, dependencies, "order to take/build", detect a cycle in a directed graph | O(V + E) | [[207. Course Schedule]] · [[210. Course Schedule II]] |
| **Union-find** | connected components, "redundant edge", is it one tree, merging groups as edges arrive | ~O(E · α(n)) | [[684. Redundant Connection]] · [[323. Number of Connected Components in an Undirected Graph]] · [[261. Graph Valid Tree]] |

#### Confusables

| This vs that | Tell them apart |
|---|---|
| BFS vs DFS (graph) | **Fewest** steps in an unweighted graph → BFS. Just visit/count/fill everything → either, DFS is shorter to write |
| Backtracking vs DP | List **all** the options → backtracking. **Count** them or find min/max → usually DP |
| Greedy vs backtracking | A local choice that's always safe → greedy. Choices that might need undoing → backtracking |
| Topological sort vs union-find | **Directed** edges, order or prerequisites → topo sort. **Undirected**, components or cycles → union-find (or DFS) |
| Fast & slow vs union-find | Exactly **one next** per node (linked list, `f(x)`) → fast & slow. **Two-way** links, "already connected?" → union-find |
| Union-find vs BFS shortest path | "**Are** they connected?" → union-find. "**How few** steps between them?" → BFS. Two-way links fit both, so they don't decide it |
| Flood fill vs BFS shortest path | "**Can** you reach it?", count or size groups → flood fill (DFS or BFS). "**How soon** / fewest" → BFS only |

---

### Level 4 — Netrunner

| Pattern | Clues | Typical time | Your problems |
|---|---|---|---|
| **Spotting DP** | "number of ways", "min/max cost", "can you reach / make", choices whose subproblems overlap, a recursion that recomputes the same inputs | — | — |
| **1D DP** | answer at `i` built from `i−1`, `i−2`…: stairs, robbing houses, decoding, best subarray ending here | O(n) | [[91. Decode Ways]] · [[53. Maximum Subarray]] · [[152. Maximum Product Subarray]] · [[300. Longest Increasing Subsequence]] |
| **2D / grid DP** | grid, only move right/down, count paths or min path cost, `dp[r][c]` from the top and left | O(m·n) | [[3882. Minimum XOR Path in a Grid]] |
| **Knapsack / subset sum** | pick items to hit a target sum, coins, "partition into equal halves", each item used once or unlimited times | O(n · target) | [[322. Coin Change]] · [[416. Partition Equal Subset Sum]] |
| **String DP** | two strings compared character by character (LCS, edit distance), or substrings of one string (palindromes), `dp[i][j]` | O(n·m) or O(n²) | [[647. Palindromic Substrings]] · [[139. Word Break]] |

#### Confusables

| This vs that | Tell them apart |
|---|---|
| Greedy vs DP | The local best choice is provably always safe → greedy. A counterexample where the local choice loses (coins 1, 3, 4 for 6) → DP |
| DP vs backtracking | **Count** or min/max → DP. **List every** option → backtracking |
| DP vs sliding window | Contiguous range with a limit and positive values → window. Choices that skip elements, or subsequences → DP |

## Links

- ⬆ [[Scanner]]
- [[Mikoshi/Ripperdoc/Scanner/Quiz|Quiz]] · [[Scanner Debrief]] · [[Leetcode]]
