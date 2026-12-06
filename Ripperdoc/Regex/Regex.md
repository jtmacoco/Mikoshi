---
title: Regex
source: "[[Ripperdoc]]"
tags: [moc, ripperdoc]
created: 2026-12-05
---

## Overview

Regex from zero: a short lesson per level, then adaptive quizzes. Read the lesson, then say "jack in regex". Practice text lives in `Assets/` (run patterns with `grep -E`).

## Quizzes

```datacorejsx
// Result notes, newest first.
const COLUMNS = [
  { id: "quiz", title: "Quiz", value: p => p.$link },
  { id: "level", title: "Level", value: p => p.value("level") ?? "" },
  { id: "score", title: "Score", value: p => p.value("score") ?? "" },
];
return function Quizzes() {
  const pages = dc.useQuery('@page and path("Mikoshi/Ripperdoc/Regex/Results")');
  const rows = [...pages].filter(p => p.$name !== "Regex Results").sort((a, b) => b.$name.localeCompare(a.$name));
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
  const pages = dc.useQuery('@page and path("Mikoshi/Ripperdoc/Regex")');
  const rows = [...pages].filter(p => p.$path.startsWith("Mikoshi/Ripperdoc/Regex/") && !isClaudeFile(p)).sort((a, b) => b.$mtime.toMillis() - a.$mtime.toMillis());
  return <dc.Table columns={COLUMNS} rows={rows} paging={15} />;
};
```

## Links

- ⬆ [[Ripperdoc]]
- ⬇ [[Mikoshi/Ripperdoc/Regex/Quiz|Quiz]]
- ⬇ [[Regex Lessons]]
- ⬇ [[Regex Debrief]]
- ⬇ [[Regex Results]]
