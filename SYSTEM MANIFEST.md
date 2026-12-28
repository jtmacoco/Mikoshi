---
title: SYSTEM MANIFEST
source: "[[SYSTEM MANIFEST]]"
tags:
  - moc
created: 2026-06-14
description: "Root of Mikoshi. Top-level MOC"
---

## Structure

```
 Mikoshi (root)
│
├──  HUD                  # Homepage dashboard
├──  Academy              # School notes & courses (graduated, legacy)
│   └──  CS134 · CS156 · CS252 · CS259 · CS271 · CS272
├──  Contracts            # Active projects & builds
│   ├──  Ideas               # Fleshed-out project ideas
│   └──  mlp-cuda-scratch
├──  Data Shards          # Book notes (fiction & non-fiction)
│   ├──  Checkmate Protocol  # Chess
│   ├──  Math Protocol       # Mental math + Daily Quiz
│   └──  Tech Protocol       # Linux Kernel Programming Part 1 & 2
├──  Directives           # TODOs & tasks
├──  Flatlined            # Archived / dead projects
│   ├──  CUDA Refresher
│   └──  Linux Kernel Contribution
├──  ICEbreaker           # Interview prep
│   ├──  Leetcode
│   ├──  System Design
│   └──  Tech Concepts
├──  Inbox                # Dump zone, sort later
├──  Memory Shards        # Daily journal
│   └──  Uplink 2026        # Sector YYYY-MM → one folder per day
├──  Netrunner            # Coding & tech
│   ├──  C
│   │   └──  Bit Manipulation
│   ├──  C++
│   │   ├──  Matrix Multiplication
│   │   └──  Types
│   ├──  CUDA Programming
│   ├──  Docker
│   ├──  Linux Kernel
│   ├──  ML Codebase         # 00 Foundations → 06 NLP
│   ├──  Parallel
│   └──  Quick Hacks         # Anything Googled twice
├──  Ripperdoc            # Guided curricula: lessons, quizzes, gigs
│   ├──  Cuda Dev
│   │   ├──  Gigs
│   │   ├──  Notes
│   │   └──  Quizzes
│   ├──  Driver Dev
│   │   ├──  Gigs
│   │   ├──  Notes
│   │   └──  Quizzes
│   ├──  Exploit Dev         # Binary exploitation / pwn (lab & CTF)
│   │   ├──  Notes
│   │   └──  Quizzes
│   ├──  Game Hacking        # Modding via RE (single-player)
│   │   ├──  Notes
│   │   └──  Quizzes
│   ├──  Git
│   │   └──  Results
│   ├──  K3s                 # Kubernetes from zero via k3s/k3d: lessons + quiz
│   │   ├──  Lessons
│   │   └──  Results
│   ├──  Kiroshi Optics      # Hex & binary speed drill
│   ├──  Linux
│   │   ├──  Lessons
│   │   └──  Results
│   ├──  Malware RE          # Reverse engineering & malware analysis
│   │   ├──  Notes
│   │   └──  Quizzes
│   ├──  Regex               # Regex from zero: lessons + quiz
│   │   ├──  Lessons
│   │   └──  Results
│   ├──  Scanner             # Leetcode pattern recognition
│   │   └──  Results
│   └──  Torch Dev           # PyTorch & practical ML
│       ├──  Notes
│       └──  Quizzes
└──  Templates            # Note templates
```

## Fast Travel

- [[HUD]]: homepage dashboard
- [[Academy]]: school notes and courses (graduated, archive)
- [[Contracts]]: projects and builds
- [[Data Shards]]: book notes
- [[Directives]]: tasks
- [[Flatlined]]: archived and dead projects
- [[ICEbreaker]]: interview prep
- [[Inbox]]: dump zone, sort later
- [[Memory Shards]]: daily journal
- [[Netrunner]]: coding and tech
- [[Ripperdoc]]: guided curricula (lessons, quizzes, gigs)
    - [[Cuda Dev]]
    - [[Driver Dev]]
    - [[Exploit Dev]]
    - [[Game Hacking]]
    - [[Mikoshi/Ripperdoc/Git/Git|Git]]
    - [[Mikoshi/Ripperdoc/K3s/K3s|K3s]]
    - [[Kiroshi Optics]]
    - [[Mikoshi/Ripperdoc/Linux/Linux|Linux]]
    - [[Malware RE]]
    - [[Mikoshi/Ripperdoc/Regex/Regex|Regex]]
    - [[Scanner]]
    - [[Torch Dev]]
- [[Templates]]: note templates

---

## Rules

- MOC (Map of Content): the index note that links to everything inside a folder or topic
- Inbox first, sort later
- Every folder has a MOC linking up and down
- Archive to Flatlined when done
- Link source back to [[SYSTEM MANIFEST]] in every MOC
