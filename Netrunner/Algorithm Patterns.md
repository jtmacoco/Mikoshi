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

## Notes

- Pair counting on sorted data: if `a[lo] + a[hi] ≤ L`, every pair from `lo` up to `hi` works, so add `hi − lo` and move `lo`.

## Links

- ⬆ [[Netrunner]]
- [[Leetcode]]
