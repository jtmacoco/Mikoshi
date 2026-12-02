---
title: Reading Hex
source: "[[Bit Manipulation]]"
tags: [netrunner, bit-manipulation]
created: 2026-11-30
stack: C
status: reference
---

## Problem / Goal

Read hex and binary at a glance, without working it out.

## Approach

- **Anchors**: `3`=0011, `5`=0101, `A`=1010, `C`=1100. Reach the neighbors by flipping a bit.
- **Complements**: digits that sum to `F` are bit flips of each other (`3`/`C`, `5`/`A`, `6`/`9`).
- **Byte to binary**: one nibble at a time. `B7` = `1011 0111`.
- **Byte to decimal**: high × 16 + low. `B7` = 176 + 7 = 183.
- **Negative bytes**: value − 256. `FE` = 254 − 256 = -2. See [[Twos Complement]].

## Code / Snippets

| Hex | Binary | Dec | ×16 |
| --- | ------ | --- | --- |
| 0   | 0000   | 0   | 0   |
| 1   | 0001   | 1   | 16  |
| 2   | 0010   | 2   | 32  |
| 3   | 0011   | 3   | 48  |
| 4   | 0100   | 4   | 64  |
| 5   | 0101   | 5   | 80  |
| 6   | 0110   | 6   | 96  |
| 7   | 0111   | 7   | 112 |
| 8   | 1000   | 8   | 128 |
| 9   | 1001   | 9   | 144 |
| A   | 1010   | 10  | 160 |
| B   | 1011   | 11  | 176 |
| C   | 1100   | 12  | 192 |
| D   | 1101   | 13  | 208 |
| E   | 1110   | 14  | 224 |
| F   | 1111   | 15  | 240 |

## Notes

## Links

- ⬆ [[Bit Manipulation]]
