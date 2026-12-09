---
title: K3s Results
source: "[[Mikoshi/Ripperdoc/K3s/K3s|K3s]]"
tags: [moc, ripperdoc]
created: 2026-12-08
---

## Overview

Results from k3s quizzes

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
  const pages = dc.useQuery('@page and path("Mikoshi/Ripperdoc/K3s/Results")');
  const rows = [...pages].filter(p => p.$name !== "K3s Results").sort((a, b) => b.$name.localeCompare(a.$name));
  return <dc.Table columns={COLUMNS} rows={rows} paging={10} />;
};
```

## Links

- ⬆ [[Mikoshi/Ripperdoc/K3s/K3s|K3s]]
