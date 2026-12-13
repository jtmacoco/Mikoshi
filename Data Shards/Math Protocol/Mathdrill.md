---
title: Mathdrill
source: "[[Math Protocol]]"
tags: [mental-math, math]
created: 2026-12-12
status: personal
---

## Description

Mental math by ear. `mathdrill` reads each problem aloud, I type the answer, then it shows the problem and my time. Run it in a terminal.

## Notes

### Commands

| Command | What it does |
|---|---|
| `mathdrill` | Full drill, using the active chapter in [[Mental Math Config]] |
| `mathdrill -n 10` | 10 problems |
| `mathdrill -c 2` | Different chapter |
| `mathdrill -s 110` | Slower voice (default 140) |
| `mathdrill -v am_michael` | Different voice (default `af_heart`) |
| `mathdrill --lead 1.5` | Longer pause before each problem, if the start gets cut off (default 0.8s, not counted in your time) |
| `mathdrill --no-log` | Don't save the score |

### During a drill

| Key | Action |
|---|---|
| Enter or `r` | Repeat the problem |
| `s` | Skip (counts as wrong) |
| `q` | Quit without saving |

### How to practice

- Work left to right: 84 + 57 → 134 → 141
- Hold only the running total and let go of the original numbers
- Start with 10 problems a day
- At about 90%, use fewer repeats, then speed up the voice

### Scores

- Finished drills go to [[Mental Math Log]], marked (Audio)
- Times include the voice reading the problem, so only compare them with other audio runs

### Where it lives

| What | Path |
|---|---|
| Script | `~/bin/mathdrill` |
| Kokoro voice (about 580 MB) | `~/.local/share/mathdrill` |

Neither is in the vault, so vault backups don't cover them. If Kokoro is missing, the drill uses espeak instead.

## Links

- ⬆ [[Math Protocol]]
- [[Secrets of Mental Math]]: the methods behind the drills
