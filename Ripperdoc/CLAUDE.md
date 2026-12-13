---
source: "[[Ripperdoc]]"
tags:
  - ripperdoc
created: 2026-12-12
---

# CLAUDE.md — Ripperdoc (shared rules)

Rules shared by every curriculum in this folder. A curriculum's own `CLAUDE.md` adds to these and wins where they conflict.

## Debrief format

A Debrief is the note I read right before a quiz. It mirrors the Review Queue in that curriculum's `Quiz.md`. Its only job is to get me ready in a few minutes, so keep it short and the same shape everywhere.

Where things live:

| What | Where |
|---|---|
| Full miss history, levels, ✅ counts | `Quiz.md` → Review Queue |
| What I actually wrote each time | `Results/` notes |
| What I need to remember | The Debrief, only this |

### Layout

Sections in this order. Don't add others.

1. **Description**: one or two lines. Use the template's wording.
2. **Built from**: a link to the **latest** result note only. Replace it each session.
3. **Focus**: up to 3 entries to read first, as a numbered list of names with their marks: the two most-missed, then the most-missed item that is one ✅ away from clearing. If no item is one ✅ away, take the third most-missed instead.
4. **Notes**: one entry per queue item, most-missed first, ties by most recent. No topic subheadings. A curriculum with tracks (Linux) puts a `###` heading per track and the entries under it.
5. **Parked**: one line per item.
6. **Cleared**: one line per item, last 10 only.
7. **Links**.

### Entry shape

````markdown
### `command`: what it does
❌ 🟡 ✅ · last slip: what I wrote last time, in a few words

```bash
command --flag arg    # what this does
```
- The rule to remember
- A second rule, only if needed

> [!info]- New to this?
> From-zero explanation. Only for items I skipped or clearly didn't know.

> [!question]- Self-check: a small scenario
> The answer.
````

- **Heading**: `### \`command\`: what it does` (`####` under a track heading). For concepts, a short plain name.
- **Marks line**: every result for the item in date order, as marks only (❌ 🟡 ✅). Then `· last slip:` and the most recent mistake in one short phrase. Add `· ⚡ preview` for next-level items. No dates, no history in parentheses.
- **Example**: one code block, at most 5 lines. It can be commands, patterns or match / no-match examples. A small table (at most 4 rows) can replace it when a comparison is clearer.
- **Rules**: at most 3 bullets, one line each.
- **New to this?**: only when I skipped or had no clue. Collapsed, so it stays out of the way. The longer explanation, tables and extra examples go here.
- **Self-check**: exactly one, collapsed, answer inside.
- If an entry needs more than this, it belongs in a lesson or a Netrunner note. Suggest one instead of growing the entry.

### Updating it (end of every session)

- New ❌ / 🟡 / skip: add an entry in the shape above.
- Existing entries: add the new mark, update `last slip:`, and keep the entry short.
- Parked: replace the entry with one line, `` - `command`: the key fact · parked YYYY-MM-DD ``. When it comes back to the queue, write a full entry again from the result notes.
- Cleared (✅ twice): one line in Cleared, `` - `command`: the key fact · cleared YYYY-MM-DD ``. Keep the 10 newest.
- Re-sort Notes and rebuild Focus.
- Replace the Built from link.
- If the Debrief doesn't exist yet, create it from the template below.

### Debrief template

Replace `<Name>`, `<name>` (the tag) and `<Folder>`. The MOC link uses the full path when the MOC's name is also used elsewhere, as with Git, K3s, Linux and Regex.

~~~markdown
---
title: <Name> Debrief
source: "[[Mikoshi/Ripperdoc/<Folder>/<Folder>|<Name>]]"
tags: [ripperdoc, <name>, jacked-in]
created: YYYY-MM-DD
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/<Folder>/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[YYYY-MM-DD <Name> Quiz]]

## Focus

1. `command` ❌ 🟡

## Notes

### `command`: what it does
❌ 🟡 · last slip: …

## Parked

_Empty._

## Cleared

_Empty._

## Links

- ⬆ [[Mikoshi/Ripperdoc/<Folder>/<Folder>|<Name>]]
- [[Mikoshi/Ripperdoc/<Folder>/Quiz|Quiz]]: the live Review Queue
~~~
