---
title: Regex Lessons
source: "[[Mikoshi/Ripperdoc/Regex/Regex|Regex]]"
tags: [moc, ripperdoc]
created: 2026-12-05
---

## Overview

One short lesson per level. Read the one for your level before you jack in. Claude writes the next lesson when you level up.

## All Notes

```datacorejsx
const COLUMNS = [
  { id: "note", title: "Note", value: p => p.$link },
  { id: "level", title: "Level", value: p => p.value("level") ?? "" },
  { id: "modified", title: "Last Touched", value: p => p.$mtime.toFormat("MMM dd") },
];
return function View() {
  const pages = dc.useQuery('@page and path("Mikoshi/Ripperdoc/Regex/Lessons")');
  const rows = [...pages].filter(p => p.$name !== "Regex Lessons").sort((a, b) => a.$name.localeCompare(b.$name));
  return <dc.Table columns={COLUMNS} rows={rows} paging={15} />;
};
```

## Links

- ⬆ [[Mikoshi/Ripperdoc/Regex/Regex|Regex]]
- ⬇ [[L1 Plain Text and the Dot]] · [[L2 Character Sets]] · [[L3 Shortcuts and Anchors]] · [[L4 Repeats]] · [[L5 Groups OR and Boundaries]]
