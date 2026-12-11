---
title: K3s
source: "[[Quick Hacks]]"
tags: [netrunner, k3s]
created: 2026-12-10
stack: Kubernetes, k3s
status: reference
---

## Problem / Goal

kubectl commands I keep forgetting. Filled in from [[Mikoshi/Ripperdoc/K3s/K3s|K3s]] Ripperdoc sessions.

## Approach

Check the context **before** running anything. kubectl hits whatever cluster the current context points at, and that might be a real one.

## Code / Snippets

### Which cluster am I on?

```bash
kubectl config get-contexts               # list all; * = current
kubectl config current-context            # where am I?
kubectl config use-context <name>         # switch (sticks)
kubectl get pods --context <name>         # one command only, no switch
```

### Where did my pod land?

```bash
kubectl get pods -o wide    # adds IP and NODE columns
kubectl get nodes -o wide   # adds node IP, OS, container runtime
```

## Notes

- `kubectl config` alone only prints help. It needs a subcommand.
- k3d contexts are named `k3d-<cluster>`.
- `-o wide` keeps the normal table and adds columns. `-o yaml` dumps the full object instead.

## Links

- ⬆ [[Quick Hacks]]
