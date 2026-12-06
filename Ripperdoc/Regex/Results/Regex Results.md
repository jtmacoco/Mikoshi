---
title: Regex Results
source: "[[Mikoshi/Ripperdoc/Regex/Regex|Regex]]"
tags: [moc, ripperdoc]
created: 2026-12-05
---

## Overview

Results from regex quizzes

## All Notes

```datacorejsx
// Reads each result note's frontmatter. Newest first.
const COLUMNS = [
  { id: "date", title: "Date", value: p => p.$link,
    render: (link, p) => <dc.Literal value={link.withDisplay(String(p.value("created") ?? p.$name).slice(0, 10))} /> },
  { id: "level", title: "Level", value: p => p.value("level") ?? "" },
  { id: "score", title: "Score", value: p => p.value("score") ?? "" },
];

return function QuizResults() {
  const pages = dc.useQuery('@page and path("Mikoshi/Ripperdoc/Regex/Results")');
  const rows = [...pages].filter(p => p.$name !== "Regex Results").sort((a, b) => b.$name.localeCompare(a.$name));
  return <dc.Table columns={COLUMNS} rows={rows} paging={10} />;
};
```

## Links

- ⬆ [[Mikoshi/Ripperdoc/Regex/Regex|Regex]]
