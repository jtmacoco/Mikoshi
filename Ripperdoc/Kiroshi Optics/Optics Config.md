---
title: Optics Config
source: "[[Kiroshi Optics]]"
tags: [ripperdoc]
created: 2026-11-30
status: active
---

## Description

Settings for [[Hex Drill]]. `target` is the median seconds per answer to beat. Level up takes 2 passing sessions in a row; the drill then offers a button that changes `level` here.

## Notes

```js
const levels = {
  1: { name: "Nibble: hex and binary",  modes: ["h2b", "b2h"], bits: 4, target: 1.5 },
  2: { name: "Nibble: hex and decimal", modes: ["h2d", "d2h"], bits: 4, target: 1.5 },
  3: { name: "Byte: hex and binary",    modes: ["h2b", "b2h"], bits: 8, target: 4 },
  4: { name: "Byte: hex and decimal",   modes: ["h2d", "d2h"], bits: 8, target: 6 },
};

const config = {
  level: 1,        // change this to switch levels
  count: 40,       // questions per session
  weak: 10,        // how many of those come from recent weak items
  accuracy: 95,    // percent needed to pass
  levels,
};
```
