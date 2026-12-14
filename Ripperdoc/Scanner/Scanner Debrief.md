---
title: Scanner Debrief
source: "[[Scanner]]"
tags: [ripperdoc, icebreaker, jacked-in]
created: 2026-12-05
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/Scanner/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-13 Scanner Quiz]]

## Focus

1. Missed: "gets stuck in a loop" + O(1) space → fast & slow ❌ ✅ 🟡
2. Topo sort vs union-find: undirected + components → union-find ❌
3. Fast & slow in disguise: array values point to indices ❌ ✅ (one ✅ from clearing)

## Notes

### Missed: "gets stuck in a loop" + O(1) space → fast & slow
❌ ✅ 🟡 · last slip: said "two pointers", named fast & slow only after a follow-up

- **Clue:** each value decides the next one (`x → f(x)`), the question is "does it repeat / how long is the loop?", and it's O(1) space. That's Floyd's: slow does 1 step, fast does 2.
- **Confusable:** plain two pointers means two positions in an array moving at the same pace. Here the **speed difference** is the trick, so say "fast & slow". A hash set works too, but it's O(n) space.

> [!question]- Self-check: a random number generator does `x = (x² + 1) mod m`. Does it ever cycle, and where does the cycle start? O(1) memory.
> Fast & slow (Floyd): next = f(current), "cycle", and O(1) memory rules out a seen-set.

### Topo sort vs union-find: undirected + components → union-find
❌ · last slip: picked topo sort for two-way cables and "how many networks" · ⚡ preview

- **Clue:** **two-way** edges arriving one at a time, plus "how many groups / are these connected?". Each edge is a `union(a, b)`. The count drops by 1 whenever a union joins two groups.
- **Confusable:** topo sort needs **directed** edges and answers "in what order?" (prerequisites, build steps). No direction means no order.

> [!question]- Self-check: friend requests come in as pairs (a, b). After each one, how many separate friend circles are there?
> Union-find: undirected pairs arriving one at a time + count components.

### Fast & slow in disguise: array values point to indices
❌ ✅ · last slip: picked "find the duplicate in 1..n" as the odd one out; reversing a list was the real one

- **Clue:** each value tells you where to go next (`i → nums[i]`), plus O(1) space or a read-only array. That's a hidden linked list, so run Floyd's.
- **Confusable:** in-place list reversal also uses pointers, but only one moves forward while it rewires links. It isn't fast & slow.

> [!question]- Self-check: an array where each cell holds the index of the next cell to jump to. Does the walk from index 0 ever repeat? O(1) space.
> Fast & slow: value → index is a chain, and O(1) space rules out a seen-set.

## Parked

_Empty._

## Cleared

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
