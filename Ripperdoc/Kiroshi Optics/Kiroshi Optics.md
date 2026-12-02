---
title: Kiroshi Optics
source: "[[Ripperdoc]]"
tags: [moc, ripperdoc]
created: 2026-11-30
---

## Overview

Daily speed drill for reading hex and binary at a glance

## All Notes

```datacorejsx
// Hides the drill's data files (they feed Hex Drill and are linked below).
const HIDDEN = ["Optics Config", "Optics Log"];
const COLUMNS = [
  { id: "note", title: "Note", value: p => p.$link },
  { id: "status", title: "Status", value: p => p.value("status") ?? "" },
  { id: "modified", title: "Last Touched", value: p => p.$mtime.toFormat("MMM dd") },
];
return function View() {
  const pages = dc.useQuery('@page and path("Mikoshi/Ripperdoc/Kiroshi Optics")');
  const rows = [...pages].filter(p => p.$path.startsWith("Mikoshi/Ripperdoc/Kiroshi Optics/") && !HIDDEN.includes(p.$name)).sort((a, b) => a.$name.localeCompare(b.$name));
  return <dc.Table columns={COLUMNS} rows={rows} paging={15} />;
};
```

## Links

- ⬆ [[Ripperdoc]]
- ⬇ [[Hex Drill]]
- ⬇ [[Optics Config]]
- ⬇ [[Optics Log]]
