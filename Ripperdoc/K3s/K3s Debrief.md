---
title: K3s Debrief
source: "[[Mikoshi/Ripperdoc/K3s/K3s|K3s]]"
tags: [ripperdoc, k3s, jacked-in]
created: 2026-12-08
status: active
---

## Description

Review this before each quiz. It's built from the [[Mikoshi/Ripperdoc/K3s/Quiz#Review Queue|Review Queue]], most-missed first. Open each self-check and answer it in your head before you peek.

Built from: [[2026-12-08 K3s Quiz]]

## Notes

### Cluster → node → pod
Missed: 12-08 ❌ (skip)

```
cluster  →  node  →  pod
```

- **Cluster**: a group of machines that Kubernetes runs as one system.
- **Node**: one machine in the cluster (a real server, a VM or, in k3d, a Docker container).
- **Pod**: the smallest thing Kubernetes runs. It wraps 1+ containers that share an IP.

They nest: a cluster has nodes, and nodes run pods. You say *what* to run, and Kubernetes picks the node. Think city → building → apartment.

> [!question]- Your app is running. Which of the three is it running *in*, and which one decides where it goes?
> It runs in a pod, and the pod sits on a node. The cluster (its control plane) picks the node.

### `kubectl config current-context`
Missed: 12-08 ❌

```bash
kubectl config current-context   # which cluster am I talking to?
kubectl config get-contexts      # list all of them; * = current
kubectl config use-context k3d-ripperdoc
```

Every kubectl command goes to the cluster the current context points at. Check it before you practice, since at work it might point at a real cluster. `kubectl cluster` isn't a command. `kubectl cluster-info` exists but shows the API server URL, not the context name.

> [!question]- You're about to delete a pod for practice. What do you run first, and what should it print?
> `kubectl config current-context`. It should print `k3d-ripperdoc`.

### kubectl = client → API server
Missed: 12-08 ❌ (skip)

```
kubectl  --HTTP request-->  API server (on the control plane / k3s server)
```

**What it is:** `kubectl` is only a command-line client. It runs nothing itself. Each command (`get`, `run`, `delete`) becomes a request to the **API server**, and the API server does the work. The cluster keeps running with kubectl closed.

**How it finds the cluster:** kubectl reads its kubeconfig file (`~/.kube/config`) and uses the current context to pick an API server. On a k3s server, the kubeconfig is at `/etc/rancher/k3s/k3s.yaml`, and `k3s kubectl` is a built-in copy.

Example: `kubectl get nodes` asks the API server, "list the nodes," and prints its answer.

> [!question]- If you uninstall kubectl from your laptop, do the pods in the cluster stop?
> No. kubectl is just a client. The cluster runs on its own, and the API server is what you talk to.

### `kubectl get pods -o wide` ⚡ L2
Missed: 12-08 ❌ (skip)

```bash
kubectl get pods -o wide
```

**What it's for:** the normal `get pods` output shows only NAME, READY, STATUS, RESTARTS and AGE. `-o wide` adds **IP** (the pod's address) and **NODE** (which machine it's on), plus NOMINATED NODE and READINESS GATES (usually `<none>`). Use it when you need to know *where* a pod landed.

```
NAME    READY   STATUS    RESTARTS   AGE   IP          NODE                    NOMINATED NODE   READINESS GATES
hello   1/1     Running   0          30s   10.42.1.5   k3d-ripperdoc-agent-0   <none>           <none>
```

(Typical output. Your IP, node and age will differ.)

> [!question]- A pod is acting weird and you suspect one bad node. Which flag shows which node it's on?
> `-o wide`, which adds the NODE column.

## Parked

Out of the queue for now (it was full). Not quizzed, not cleared.

## Cleared

Last 10 only.

## Links

- ⬆ [[Mikoshi/Ripperdoc/K3s/K3s|K3s]]
- [[Mikoshi/Ripperdoc/K3s/Quiz|Quiz]]: the live Review Queue
