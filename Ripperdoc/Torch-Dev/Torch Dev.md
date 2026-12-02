---
title: Torch Dev
source: "[[Ripperdoc]]"
tags: [moc, ripperdoc]
created: 2026-11-27
---

## Overview

Learning PyTorch and practical ML by building and training models: tensors, autograd, training loops, CNNs, transformers, performance, and custom ops. Claude assigns gigs and reviews my code; progress is tracked in [[Mikoshi/Ripperdoc/Torch-Dev/progress|progress]]. Concepts that stick graduate to [[ML Codebase]].

## Gigs

```datacorejsx
// One row per gig: links to the gig's README. Named by frontmatter title, else folder name.
const gigName = p => p.value("title") ?? p.$path.split("/").slice(-2, -1)[0];
const COLUMNS = [
  { id: "gig", title: "Gig", value: p => gigName(p),
    render: (name, p) => <dc.Literal value={p.$link.withDisplay(name)} /> },
  { id: "status", title: "Status", value: p => p.value("status") ?? "" },
  { id: "modified", title: "Last Touched", value: p => p.$mtime.toFormat("MMM dd") },
];
return function Gigs() {
  const pages = dc.useQuery('@page and path("Mikoshi/Ripperdoc/Torch-Dev/Gigs")');
  const rows = [...pages].sort((a, b) => a.$path.localeCompare(b.$path));
  return <dc.Table columns={COLUMNS} rows={rows} />;
};
```

## All Notes

```datacorejsx
// Hides Claude instruction files: CLAUDE.md and slash commands (tag: command).
const isClaudeFile = p => p.$name === "CLAUDE" || p.$tags.includes("#command");
// READMEs show their gig folder, e.g. "README (01-saxpy)".
const noteLabel = p => p.$name === "README" ? `README (${p.$path.split("/").at(-2)})` : p.$name;
const COLUMNS = [
  { id: "note", title: "Note", value: p => p.$link,
    render: (link, p) => <dc.Literal value={link.withDisplay(noteLabel(p))} /> },
  { id: "status", title: "Status", value: p => p.value("status") ?? "" },
  { id: "modified", title: "Last Touched", value: p => p.$mtime.toFormat("MMM dd") },
];
return function View() {
  const pages = dc.useQuery('@page and path("Mikoshi/Ripperdoc/Torch-Dev")');
  const rows = [...pages].filter(p => p.$path.startsWith("Mikoshi/Ripperdoc/Torch-Dev/") && !isClaudeFile(p)).sort((a, b) => noteLabel(a).localeCompare(noteLabel(b)));
  return <dc.Table columns={COLUMNS} rows={rows} paging={15} />;
};
```

## Links

- ⬆ [[Ripperdoc]]
- ⬇ [[Torch Dev Quizzes]] · [[Torch Dev Notes]]
