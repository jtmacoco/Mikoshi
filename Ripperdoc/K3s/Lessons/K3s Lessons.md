---
title: K3s Lessons
source: "[[Mikoshi/Ripperdoc/K3s/K3s|K3s]]"
tags: [moc, ripperdoc]
created: 2026-12-08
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
  const pages = dc.useQuery('@page and path("Mikoshi/Ripperdoc/K3s/Lessons")');
  const rows = [...pages].filter(p => p.$name !== "K3s Lessons").sort((a, b) => a.$name.localeCompare(b.$name));
  return <dc.Table columns={COLUMNS} rows={rows} paging={15} />;
};
```

## Links

- ⬆ [[Mikoshi/Ripperdoc/K3s/K3s|K3s]]
- ⬇ [[L1 What Is a Cluster]]
