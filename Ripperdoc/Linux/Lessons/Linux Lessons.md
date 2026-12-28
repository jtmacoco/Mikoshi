---
title: Linux Lessons
source: "[[Mikoshi/Ripperdoc/Linux/Linux|Linux]]"
tags: [moc, ripperdoc]
created: 2026-12-27
---

## Overview

Short lessons for tools that are new to me: one tool per note. Read it, run the examples, then take a quiz on just that tool.

## All Notes

```datacorejsx
const COLUMNS = [
  { id: "note", title: "Note", value: p => p.$link },
  { id: "level", title: "Level", value: p => p.value("level") ?? "" },
  { id: "modified", title: "Last Touched", value: p => p.$mtime.toFormat("MMM dd") },
];
return function View() {
  const pages = dc.useQuery('@page and path("Mikoshi/Ripperdoc/Linux/Lessons")');
  const rows = [...pages].filter(p => p.$name !== "Linux Lessons").sort((a, b) => a.$name.localeCompare(b.$name));
  return <dc.Table columns={COLUMNS} rows={rows} paging={15} />;
};
```

## Links

- ⬆ [[Mikoshi/Ripperdoc/Linux/Linux|Linux]]
- ⬇ [[L5 Sed]]
