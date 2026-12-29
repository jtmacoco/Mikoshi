---
title: L5 Sed
source: "[[Linux Lessons]]"
tags: [ripperdoc, linux]
created: 2026-12-27
status: active
level: 5 — Fixer
---

## Description

Level 5 lesson. `sed` is find and replace for the terminal. It reads a file **one line at a time**, makes your change to each line and prints the result.

## Notes

### 0. Make a practice file

Paste this first. Every example below uses it.

```bash
cd "$(mktemp -d)"      # a fresh throwaway folder
printf '%s\n' '# boot settings' 'name=arasaka' 'path=/boot/arasaka.bin' \
  'backup=/boot/arasaka.bin,/mnt/arasaka.bin' 'debug=true' 'timeout=5' > boot.cfg
cat boot.cfg
```

```
# boot settings
name=arasaka
path=/boot/arasaka.bin
backup=/boot/arasaka.bin,/mnt/arasaka.bin
debug=true
timeout=5
```

### 1. The basic shape

```bash
sed 's/arasaka/mikoshi/' boot.cfg
```

| Piece       | Means                                                          |
| ----------- | -------------------------------------------------------------- |
| `sed`       | the tool                                                       |
| `'…'`       | the script: what to do. Single quotes keep the shell out of it |
| `s`         | substitute (replace)                                           |
| `/arasaka/` | what to find                                                   |
| `mikoshi/`  | what to put there. The **third slash is required**             |
| `boot.cfg`  | the file, always last                                          |

Forget the last slash and you get `unterminated 's' command`.

### 2. `g`: every match, not just the first

Without `g`, `sed` changes only the **first** match on each line. Here's the `backup=` line both ways:

| Script                | Result                                      |
| --------------------- | ------------------------------------------- |
| `s/arasaka/mikoshi/`  | `backup=/boot/mikoshi.bin,/mnt/arasaka.bin` |
| `s/arasaka/mikoshi/g` | `backup=/boot/mikoshi.bin,/mnt/mikoshi.bin` |

### 3. `-i`: save the change

Plain `sed` only prints. The file stays the same until you add `-i` (in place).

| Command                     | What happens                                      |
| --------------------------- | ------------------------------------------------- |
| `sed 's/a/b/g' file`        | Prints the result, file unchanged                 |
| `sed -i 's/a/b/g' file`     | Changes the file, prints nothing                  |
| `sed -i.bak 's/a/b/g' file` | Changes the file, keeps the old one as `file.bak` |

**Habit:** run it without `-i`, check the output, press `↑` and add `-i`.

### 4. Pick which lines

Put a line number or a `/pattern/` in front of the command. `d` deletes the line.

| Script | Does |
|---|---|
| `5s/true/false/` | Replace on line 5 only |
| `/^debug/s/true/false/` | Replace only on lines starting with `debug` |
| `1d` | Delete line 1 |
| `2,4d` | Delete lines 2 to 4 |
| `/^#/d` | Delete lines starting with `#` |

### 5. Replacing paths

Slashes in a path clash with the slashes in `s/…/…/`. Use another separator, like `|`:

```bash
sed 's|/boot|/efi|g' boot.cfg     # path=/efi/arasaka.bin
```

### Cheat line

`sed -i 's/old/new/g' file` · three slashes · `g` = all on the line · `-i` = save · `d` = delete line · `s|…|…|` for paths

### Self-check

> [!question]- You run `sed 's/true/false/' boot.cfg`, then `cat boot.cfg`. What does `debug=` say?
> `true`. Without `-i`, `sed` only prints the change.

> [!question]- What's wrong with `sed -i 's/5/10' boot.cfg`?
> The third slash is missing: `sed -i 's/5/10/' boot.cfg`.

> [!question]- Print `boot.cfg` without its comment line.
> `sed '/^#/d' boot.cfg`

> [!question]- Change every `/mnt` to `/media` in `boot.cfg` and save it.
> `sed -i 's|/mnt|/media|g' boot.cfg`

### Try it

1. `sed 's/arasaka/mikoshi/' boot.cfg`: look at the `backup=` line, then add `g` and compare
2. `sed '/^#/d' boot.cfg`: the comment is gone from the output, but not from the file
3. `sed -i.bak 's/true/false/' boot.cfg`, then `diff boot.cfg.bak boot.cfg`: see exactly what changed

## Links

- ⬆ [[Linux Lessons]]
