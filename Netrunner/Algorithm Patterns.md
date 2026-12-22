---
title: Algorithm Patterns
source: "[[Netrunner]]"
tags: [netrunner, leetcode]
created: 2026-12-08
stack: Leetcode
status: reference
---

## Problem / Goal

Leetcode patterns that stuck: what each one is, when to reach for it, and the clues that give it away.

## Approach

### Stack
- **What:** last in, first out. Push as you go and pop the most recent item.
- **When:** the answer depends on the most recent unmatched or unfinished thing.
- **Clues:** matching brackets, nesting depth, "most recent", undo, back button, evaluating expressions.
- **Not it:** no nesting and no "most recent" means no stack. With one bracket type, a depth counter does the job in O(1) space.
- **Time:** O(n), O(1) per push/pop.

### Two pointers
- **What:** two indices, usually at opposite ends, that move inward based on a comparison.
- **When:** pairs or triplets on **sorted** data, palindromes, in-place rearranging, comparing from both ends.
- **Clues:** "sorted" (by value), "pair/triplet", "in-place" or "only a few variables" (O(1) space), "from both ends".
- **Not it:** "in order" or "as they happened" is time order, not sorted. Use a hash set for unsorted pair sums. A contiguous range with a limit is a sliding window.
- **Time:** O(n), O(1) space.

### Sliding window
- **What:** two indices that both move right, holding a contiguous range. Grow on the right, shrink from the left when the range breaks the rule.
- **When:** longest/shortest/max over a **contiguous** subarray or substring with a limit or target.
- **Clues:** "contiguous", "consecutive", "back-to-back", "substring", "at most k", "without repeating", "sum ≥ S" with positive values.
- **Not it:** sorted data or comparing from both ends is two pointers. Negative values or "sum equals k" is prefix sum + hash map.
- **Time:** O(n). Often a hash map/set inside to track what's in the window.

### Hash map / set
- **What:** O(1) lookup of "have I seen this?" or "how many of this?".
- **When:** duplicates, counting, grouping, unsorted pair sums.
- **Clues:** "seen before", "appears a second time", frequency, anagram/rearrangement, "pair sums to X" on **unsorted** data.
- **Not it:** sorted data with O(1) space wanted is two pointers. Pairs "divisible by k" means counting remainders in a map, not sorting.
- **Time:** O(n), O(n) space.

### Heap / top K
- **What:** a priority queue that gives the min (or max) in O(log n). For the top k, keep a **min-heap of size k** and pop the smallest whenever it grows past k.
- **When:** you need only the k largest, smallest or closest, the data streams in, or you keep taking the current min/max.
- **Clues:** "top k", "kth largest", "k closest", "so far" (a stream), merge k sorted lists, k ≪ n, tight memory.
- **Not it:** if you need everything in order once, just sort. With small n, sorting is simpler.
- **Time:** O(n log k), O(k) space. Compare with O(n log n) for a full sort.

### Prefix sum
- **What:** `pre[i]` = the sum of the first i values. The sum from i to j is `pre[j+1] − pre[i]`.
- **When:** many range-sum queries, or counting subarrays whose sum is exactly k (prefix sum + hash map of prefix counts).
- **Clues:** "total from day i to j" asked **many** times, "subarray sum equals k", negatives allowed, "product except self".
- **Not it:** a single query is just a loop. A contiguous range with a limit and positive values is a sliding window.
- **Time:** O(n) to build, O(1) per query. For "sum equals k": O(n) time, O(n) space.

### Tree DFS vs BFS
- **What:** DFS recurses down the subtrees. BFS uses a queue and handles one level at a time (`for _ in range(len(q))`).
- **When:** use DFS when the answer is built from the subtrees. Use BFS when the answer is per level or closest to the root.
- **Clues:** DFS for height, depth, diameter, same/mirror and path sums. BFS for "each level", "each tier", "layer by layer", rightmost per level and the minimum depth.
- **Not it:** DFS with a `depth` parameter can fake level order, but BFS is the natural fit.
- **Time:** O(n). DFS space O(h), BFS space O(width).

### Fast & slow pointers
- **What:** two runners on the same chain. Slow takes 1 step, fast takes 2. If there's a cycle they meet. Reset one to the start and step both by 1, and they meet at the cycle's start.
- **When:** cycle detection or "does it repeat?" with O(1) space, the middle of a linked list, or an array whose values point to indices (`i → nums[i]`).
- **Clues:** "eventually repeats / loops", `x → f(x)` sequences, "find the duplicate in 1..n" read-only, "can't store the history".
- **Not it:** a hash set of seen values works, but it's O(n) space. XOR only finds a duplicate that appears exactly twice with nothing missing.
- **Time:** O(n), O(1) space.

### BFS shortest path
- **What:** a queue that explores one ring at a time. Ring `d` is everything exactly `d` steps away, so the first time you reach the target is the shortest path.
- **When:** fewest steps in an **unweighted** grid or graph, where every move costs the same.
- **Clues:** "fewest moves / steps / minutes", "minimum number of moves", equal-cost moves. The nodes can be cells, lock codes or words. Many starting points at once → put them all in the queue first (multi-source).
- **Not it:** DFS and backtracking find *a* path, not the shortest. Different move costs → Dijkstra. Only "what's connected" → flood fill (either DFS or BFS).
- **Time:** O(V + E), grid O(m·n).

### Topological sort
- **What:** order the nodes of a **directed** graph so every edge `a → b` has `a` first. Kahn's: queue every node with in-degree 0, pop one, lower its neighbors' in-degrees, and repeat. Nodes left over mean there's a cycle.
- **When:** dependencies, prerequisites, build or install order, "is it possible to finish them all?".
- **Clues:** "A needs B first", "must be compiled / taken / installed before", "return a valid order", "is there a circular dependency?".
- **Not it:** two-way edges or "how many groups" is union-find, which ignores direction. "Every possible order" is backtracking.
- **Time:** O(V + E).

### Greedy (farthest reach)
- **What:** one pass that keeps a best-so-far and never undoes a choice. For jump problems: `reach = max(reach, i + jump[i])`, stuck if `i > reach`. For min jumps, count a jump each time `i` passes the end of the current range.
- **When:** the locally best move is always safe, for example "can you reach the end?" with a range from each spot, or interval scheduling sorted by end.
- **Clues:** "can you reach", "minimum jumps", a range or fuel from each position, "most non-overlapping", one pass with a running max.
- **Not it:** the ranges don't add up, so prefix sum doesn't apply. DP works but is O(n²). If a local choice can lose (coins 1, 3, 4 for 6), use DP. Gas station: when the tank goes negative, move the start to `i + 1`.
- **Time:** O(n), or O(n log n) if you sort first.

## Notes

- Read `n` first: up to ~5 000, O(n²) is fine. At 10⁵ and up you need O(n log n) or O(n). At 10⁹, O(log n).
- Pair counting on sorted data: if `a[lo] + a[hi] ≤ L`, every pair from `lo` up to `hi` works, so add `hi − lo` and move `lo`.

## Links

- ⬆ [[Netrunner]]
- [[Leetcode]]
