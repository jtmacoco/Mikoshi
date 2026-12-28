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
cat > boot.cfg <<'EOF'
# boot settings
name=arasaka
path=/boot/arasaka.bin
backup=/boot/arasaka.bin,/mnt/arasaka.bin
debug=true
timeout=5
