---
title: Scanner Debrief
source: "[[Scanner]]"
tags: [ripperdoc, icebreaker, jacked-in]
created: 2026-12-05
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Scanner/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-12 Scanner Quiz]]

## Focus

1. Heap vs sort: top k with k ≪ n ❌ ✅ 🟡 🟡 🟡 ✅
2. Fast & slow in disguise: array values point to indices ❌
3. Missed: many range queries → prefix sum 🟡 ✅ (one ✅ from clearing)

## Notes

### Heap vs sort: top k with k ≪ n → heap
❌ ✅ 🟡 🟡 🟡 ✅ · last slip: "k ≪ n" only came out after a follow-up

- **Clue:** "the **25** with the most" out of **5 × 10⁶**. When k is tiny next to n, keep a min-heap of size k: O(n log k).
- **Confusable:** sorting works, but it orders all n items to keep k: O(n log n). In an interview, that's the "works but worse" answer.
- Lead with it, unprompted: **"top k, k ≪ n → heap of size k, O(n log k)."**

> [!question]- Self-check: 5 × 10⁶ server response times. Return the 50 slowest.
> Heap: top k with k ≪ n, so a min-heap of size 50.

### Fast & slow in disguise: array values point to indices
❌ · last slip: picked "find the duplicate in 1..n" as the odd one out; reversing a list was the real one

- **Clue:** each value tells you where to go next (`i → nums[i]`), plus O(1) space. That's a hidden linked list, so run Floyd's.
- **Confusable:** in-place list reversal also uses pointers, but only one moves forward while it rewires links. It isn't fast & slow.
- In odd one out, ask "which one *doesn't* share the pattern?"

> [!question]- Self-check: an array where each cell holds the index of the next cell to jump to. Does the walk from index 0 ever repeat? O(1) space.
> Fast & slow: value → index is a chain, and O(1) space rules out a seen-set.

### Missed: many range queries → prefix sum
🟡 ✅ · last slip: named "total from i to j" but not the 10⁵ queries

- **Clue:** `q ≤ 10⁵` questions of the form "sum from i to j". Build `pre[]` once, then each answer is `pre[j+1] − pre[i]` in O(1).
- **Confusable:** negatives rule out a sliding window, but they don't point to prefix sum. *Many* range questions do.

> [!question]- Self-check: players ask 10⁵ times "how many points between round a and round b?"
> Prefix sum: many range-sum queries, O(1) each after O(n) setup.

### Missed: "gets stuck in a loop" + O(1) space → fast & slow
❌ ✅ · last slip: skipped

- **Clue:** each value decides the next one, and the question is "does it end or loop forever?", in O(1) space. Run a slow and a fast pointer (Floyd's cycle detection).
- **Confusable:** a hash set of seen values works too, but it's O(n) space. "Few variables" rules it out.

> [!question]- Self-check: repeatedly replace a number with the sum of the cubes of its digits. Does it reach 1 or cycle? O(1) space.
> Fast & slow: next = f(current), and O(1) space rules out a seen-set.

### Tree DFS vs BFS: "per layer" → BFS
🟡 ✅ · last slip: described BFS as "layer by layer", then picked DFS

- **Clue:** "for each layer" or "per level" means a queue, processed one level at a time.
- **Confusable:** DFS is for answers built from subtrees (height, diameter, path sums). A right-first DFS can fake level order, but it's a trick, not the natural fit.

> [!question]- Self-check: return the largest value on each level of a binary tree.
> BFS: "each level" → a queue, one level at a time.

## Parked

_Empty._

## Cleared

- "Longest substring" → contiguous → sliding window · cleared 2026-12-12
- Two pointers vs sliding window · cleared 2026-12-09
- Hash set vs two pointers: "in order" ≠ sorted · cleared 2026-12-09
- `n ≤ 5 000` → O(n²) is fine · cleared 2026-12-09
- Stack: give the clue (most recent / nesting) · cleared 2026-12-08
- Sorted + pairs + O(1) space → two pointers · cleared 2026-12-08

## Links

- ⬆ [[Scanner]]
- [[Mikoshi/Ripperdoc/Scanner/Quiz|Quiz]]: the live Review Queue · [[Pattern Codex]]
