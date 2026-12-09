---
title: K3s
source: "[[Ripperdoc]]"
tags: [moc, ripperdoc]
created: 2026-12-08
---

## Overview

Kubernetes from zero, through k3s: a short lesson per level, then adaptive quizzes. Read the lesson, then say "jack in k3s". Practice runs on a local k3d cluster called `ripperdoc`.

## Quizzes

```datacorejsx
// Result notes, newest first.
const COLUMNS = [
  { id: "quiz", title: "Quiz", value: p => p.$link },
  { id: "level", title: "Level", value: p => p.value("level") ?? "" },
  { id: "score", title: "Score", value: p => p.value("score") ?? "" },
];
return function Quizzes() {
  const pages = dc.useQuery('@page and path("Mikoshi/Ripperdoc/K3s/Results")');
  const rows = [...pages].filter(p => p.$name !== "K3s Results").sort((a, b) => b.$name.localeCompare(a.$name));
  return <dc.Table columns={COLUMNS} rows={rows} paging={10} />;
};
```

## All Notes

```datacorejsx
// Hides Claude instruction files: CLAUDE.md and slash commands (tag: command).
const isClaudeFile = p => p.$name === "CLAUDE" || p.$tags.includes("#command");
const COLUMNS = [
  { id: "note", title: "Note", value: p => p.$link },
  { id: "status", title: "Status", value: p => p.value("status") ?? "" },
  { id: "modified", title: "Last Touched", value: p => p.$mtime.toFormat("MMM dd") },
];
return function View() {
  const pages = dc.useQuery('@page and path("Mikoshi/Ripperdoc/K3s")');
  const rows = [...pages].filter(p => p.$path.startsWith("Mikoshi/Ripperdoc/K3s/") && !isClaudeFile(p)).sort((a, b) => b.$mtime.toMillis() - a.$mtime.toMillis());
  return <dc.Table columns={COLUMNS} rows={rows} paging={15} />;
};
```

## Links

- ⬆ [[Ripperdoc]]
- ⬇ [[Mikoshi/Ripperdoc/K3s/Quiz|Quiz]]
- ⬇ [[K3s Lessons]]
- ⬇ [[K3s Debrief]]
- ⬇ [[K3s Results]]
