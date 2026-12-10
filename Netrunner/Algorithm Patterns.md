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

## Notes

- Read `n` first: up to ~5 000, O(n²) is fine. At 10⁵ and up you need O(n log n) or O(n). At 10⁹, O(log n).
- Pair counting on sorted data: if `a[lo] + a[hi] ≤ L`, every pair from `lo` up to `hi` works, so add `hi − lo` and move `lo`.

## Links

- ⬆ [[Netrunner]]
- [[Leetcode]]
