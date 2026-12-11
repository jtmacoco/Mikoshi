---
title: K3s Debrief
source: "[[Mikoshi/Ripperdoc/K3s/K3s|K3s]]"
tags: [ripperdoc, k3s, jacked-in]
created: 2026-12-08
status: active
---

## Description

Review this before each quiz. It's built from the [[Mikoshi/Ripperdoc/K3s/Quiz#Review Queue|Review Queue]], most-missed first. Open each self-check and answer it in your head before you peek.

Built from: [[2026-12-08 K3s Quiz]], [[2026-12-09 K3s Quiz]], [[2026-12-10 K3s Quiz]]

## Notes

### `kubectl config current-context`
Missed: 12-08 ❌ · 12-09 🟡 (said `kubectl config`) · 12-10 ❌ (skip)

```bash
kubectl config current-context   # which cluster am I talking to?
kubectl config get-contexts      # list all of them; * = current
kubectl config use-context k3d-ripperdoc
```

Every kubectl command goes to the cluster the current context points at. Check it before you practice, since at work it might point at a real cluster. `kubectl config` alone only prints a help list, so you need the `current-context` subcommand. `kubectl cluster` isn't a command. `kubectl cluster-info` exists but shows the API server URL, not the context name.

> [!question]- You're about to delete a pod for practice. What do you run first, and what should it print?
> `kubectl config current-context`. It should print `k3d-ripperdoc`.

### `kubectl get pods -o wide` ⚡ L2
Missed: 12-08 ❌ (skip) · 12-09 ❌ (skip) · 12-10 ❌ (skip)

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

### Cluster → node → pod
Missed: 12-08 ❌ (skip) · 12-09 ❌ (said pods contain nodes) · ✅ 12-10 (1 of 2 to clear)

```
cluster  →  node  →  pod
```

- **Cluster**: a group of machines that Kubernetes runs as one system.
- **Node**: one machine in the cluster (a real server, a VM or, in k3d, a Docker container).
- **Pod**: the smallest thing Kubernetes runs. It wraps 1+ containers that share an IP.

They nest: a cluster has nodes, and nodes run pods. **A node is a machine and a pod is a workload, so machines hold pods, never the reverse.** You say *what* to run, and Kubernetes picks the node. Think city → building → apartment.

> [!question]- Your app is running. Which of the three is it running *in*, and which one decides where it goes?
> It runs in a pod, and the pod sits on a node. The cluster (its control plane) picks the node.

### kubectl = client → API server
Missed: 12-08 ❌ (skip) · 12-09 🟡 (said "control plane", not the API server) · ✅ 12-10 (1 of 2 to clear)

```
kubectl  --HTTP request-->  API server (on the control plane / k3s server)
```

The control plane is several parts. The one kubectl talks to is the **API server**. Name it exactly.

**What it is:** `kubectl` is only a command-line client. It runs nothing itself. Each command (`get`, `run`, `delete`) becomes a request to the **API server**, and the API server does the work. The cluster keeps running with kubectl closed.

**How it finds the cluster:** kubectl reads its kubeconfig file (`~/.kube/config`) and uses the current context to pick an API server. On a k3s server, the kubeconfig is at `/etc/rancher/k3s/k3s.yaml`, and `k3s kubectl` is a built-in copy.

Example: `kubectl get nodes` asks the API server, "list the nodes," and prints its answer.

> [!question]- If you uninstall kubectl from your laptop, do the pods in the cluster stop?
> No. kubectl is just a client. The cluster runs on its own, and the API server is what you talk to.

### Pod containers: same node, shared `localhost`
Missed: 12-09 🟡 (said they can be split across nodes) · ✅ 12-10 (1 of 2 to clear)

```
one pod = one node, always · containers inside share one IP → localhost works
```

A pod is the unit Kubernetes places, so all of its containers go to the same node together. That's *why* they can share `localhost`, because containers on different machines couldn't. If you want copies spread across nodes, you run more pods (replicas), not more containers in one pod.

> [!question]- A pod has `app` and `sidecar` containers. Can `app` be on agent-0 while `sidecar` is on agent-1?
> No. A pod is never split. Both containers run on the same node and share its IP.

### Traefik = k3s built-in Ingress
Missed: 12-09 ❌ (hint, still missed) · ✅ 12-10 (1 of 2 to clear)

```
Traefik: outside HTTP traffic → the right app inside the cluster
```

**What it's for:** a browser outside the cluster can't reach pods directly. An *Ingress controller* sits at the edge, takes the HTTP request and forwards it to the right app by hostname or path. k3s ships **Traefik** as that controller. Full Kubernetes ships none (you'd usually install ingress-nginx), so this is a k3s difference.

You can see it with `kubectl get pods -n kube-system`, which shows a `traefik-…` pod and `svclb-traefik-…` pods (ServiceLB giving Traefik an external IP).

| Built-in | Job |
|---|---|
| containerd | runs containers |
| CoreDNS | DNS inside the cluster |
| Traefik | outside web traffic → apps |
| ServiceLB | `LoadBalancer` services without a cloud |
| local-path | storage on the node's disk |

> [!question]- Which k3s built-in would you check if a website on the cluster can't be reached from a browser?
> Traefik, the Ingress controller that routes outside HTTP traffic to apps.

### k3s vs k3d
Missed: 12-09 ❌ (skip) · ✅ 12-10 (1 of 2 to clear)

```
k3s = a lightweight Kubernetes (one binary, installed on real machines/VMs)
k3d = a tool that runs k3s inside Docker (each node is a container)
```

**From zero:** k3s *is* Kubernetes, made small. Install it on a server and that machine becomes a cluster node. It's what you run at work. k3d is a wrapper: instead of several machines, it starts each k3s node as a Docker container on your laptop, which makes clusters cheap to create and delete.

Memory trick: **s = server**, **d = Docker**.

```bash
k3d cluster create ripperdoc --agents 2   # 1 server + 2 agents, as 3 containers
docker ps --filter name=k3d-ripperdoc     # see the nodes as containers
```

> [!question]- Your work cluster runs on three VMs. Is that k3s or k3d? And your laptop practice cluster?
> Work = k3s installed on the VMs. Laptop = k3d (k3s inside Docker containers).

### `kubectl config use-context`
Missed: 12-10 ❌ (skip)

```bash
kubectl config use-context k3d-ripperdoc
```

**From zero:** kubectl can know about many clusters, and each one is a *context* in your kubeconfig. `use-context` **switches** which one is current. The change is saved, so every command after it goes to that cluster until you switch again.

| Command | Question it answers |
|---|---|
| `kubectl config get-contexts` | Where *could* I go? (`*` = current) |
| `kubectl config current-context` | Where am I? |
| `kubectl config use-context X` | Go to X |
| `kubectl get pods --context X` | Run just this one command against X, without switching |

> [!question]- `current-context` printed a work cluster. What do you type to get back to practice?
> `kubectl config use-context k3d-ripperdoc`

### k3d `serverlb` isn't a node
Missed: 12-10 🟡 (counted 3 nodes, but named `server-0` as the non-node)

```
k3d-ripperdoc-server-0   → node (control plane)
k3d-ripperdoc-agent-0/1  → nodes (workers)
k3d-ripperdoc-serverlb   → NOT a node: k3d's load balancer in front of the cluster
```

`server-0` is the most important node, because it runs the API server. The giveaway is the image: nodes run `rancher/k3s:…-k3s1`, while `serverlb` runs `k3d-proxy`. `kubectl get nodes` only ever lists real nodes, so `serverlb` never shows up there.

> [!question]- `docker ps` shows server-0, agent-0, agent-1 and serverlb. Which one does `kubectl get nodes` leave out?
> `serverlb`. It's k3d's proxy, not a Kubernetes node.

## Parked

Out of the queue for now (it was full). Not quizzed, not cleared.

## Cleared

Last 10 only.

## Links

- ⬆ [[Mikoshi/Ripperdoc/K3s/K3s|K3s]]
- [[Mikoshi/Ripperdoc/K3s/Quiz|Quiz]]: the live Review Queue
