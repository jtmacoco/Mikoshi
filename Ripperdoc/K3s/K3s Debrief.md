---
title: K3s Debrief
source: "[[Mikoshi/Ripperdoc/K3s/K3s|K3s]]"
tags: [ripperdoc, k3s, jacked-in]
created: 2026-12-08
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/K3s/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-12 K3s Quiz]]

## Focus

1. `kubectl get pods -o wide` ❌ ❌ ❌ ❌
2. `kubectl config current-context` ❌ 🟡 ❌ ✅
3. `kubectl config use-context` ❌ ✅ (one ✅ from clearing)

## Notes

### `kubectl get pods -o wide`
❌ ❌ ❌ ❌ · last slip: skipped · ⚡ preview

```bash
kubectl get pods -o wide   # adds IP and NODE columns
```
- Use it when you need to know *where* a pod landed: its IP, and which node it's on.
- `-o` = output format: `wide` = more columns, `yaml` = the full object.

> [!info]- New to this?
> Plain `get pods` shows only NAME, READY, STATUS, RESTARTS and AGE. `-o wide` adds **IP** (the pod's address) and **NODE** (which machine it's on), plus NOMINATED NODE and READINESS GATES, which are usually `<none>`.
> ```
> NAME    READY   STATUS    RESTARTS   AGE   IP          NODE
> hello   1/1     Running   0          30s   10.42.1.5   k3d-ripperdoc-agent-0
> ```

> [!question]- Self-check: a pod is acting weird and you suspect one bad node. Which flag shows which node it's on?
> `-o wide`, which adds the NODE column.

### `kubectl config current-context`
❌ 🟡 ❌ ✅ · last slip: skipped

```bash
kubectl config current-context   # which cluster am I talking to?
kubectl config get-contexts      # list all of them; * = current
```
- Every kubectl command goes to the current context. Check it before practicing: at work it might point at a real cluster.
- `kubectl config` alone only prints help. `kubectl cluster-info` shows the API server URL, not the context name.

> [!question]- Self-check: you're about to delete a pod for practice. What do you run first, and what should it print?
> `kubectl config current-context`. It should print `k3d-ripperdoc`.

### Cluster → node → pod
❌ ❌ ✅ 🟡 · last slip: said what each holds, not what each is

```
cluster   = the whole system: control plane + all nodes
node      = one machine (VM, server, or a Docker container in k3d)
pod       = smallest unit k8s runs; 1+ containers, one IP
container = a running instance of an image
```
- A node is a **machine** and a pod is a **workload**. Machines hold pods, never the reverse.
- Pods hold containers, not images. An image is the template a container is started from.

> [!question]- Self-check: your app is running. Which of the three is it running *in*, and which one decides where it goes?
> It runs in a pod, and the pod sits on a node. The cluster's control plane picks the node.

### kubectl = client → API server
❌ 🟡 ✅ ❌ · last slip: blamed the URI for a refused connection on 6443

```
kubectl  --HTTP request-->  API server (port 6443, on the k3s server)
```
- kubectl talks **only** to the API server, never to nodes or pods directly.
- Server down = kubectl blind, but pods already running on agents keep running.
- `connection ... :6443 was refused` = can't reach the API server. Check the server node first.

> [!question]- Self-check: if you uninstall kubectl from your laptop, do the pods in the cluster stop?
> No. kubectl is just a client. The cluster runs on its own.

### Traefik = k3s built-in Ingress
❌ ✅ 🟡 · last slip: picked the `svclb-traefik` pod, not `traefik`

```
browser → svclb-traefik (ServiceLB: opens 80/443 on the node) → traefik (Ingress controller: routes by host/path) → app
```
- The `traefik-…` pod does the routing, and its job is called **Ingress controller**. `svclb-…` is just the door.
- k3s ships Traefik. Full Kubernetes ships no Ingress controller.

> [!info]- New to this?
> | Built-in | Job |
> |---|---|
> | CoreDNS | DNS inside the cluster |
> | Traefik | Ingress controller: outside web traffic → apps |
> | ServiceLB (`svclb-*`) | `LoadBalancer` services without a cloud |
> | local-path | storage on the node's disk |

> [!question]- Self-check: which k3s built-in would you check if a website on the cluster can't be reached from a browser?
> Traefik, the Ingress controller.

### k3d `serverlb` isn't a node
🟡 🟡 · last slip: named `serverlb` right, but still counted it as a node

```
k3d-<name>-server-0     → node (rancher/k3s image)
k3d-<name>-agent-0/1    → nodes (rancher/k3s image)
k3d-<name>-serverlb     → NOT a node (k3d-proxy image)
```
- Count only the `rancher/k3s` containers. `serverlb` is a proxy that gives kubectl and mapped ports one stable address.

> [!question]- Self-check: `docker ps` shows server-0, agent-0, agent-1, agent-2 and serverlb. How many nodes does `kubectl get nodes` list?
> 4. Every container except `serverlb`.

### `kubectl config use-context`
❌ ✅ · last slip: skipped

```bash
kubectl config use-context k3d-ripperdoc   # switch; saved until you switch again
kubectl get pods --context k3d-ripperdoc   # one command only, no switch
```
- `get-contexts` = where could I go, `current-context` = where am I, `use-context X` = go to X.

> [!question]- Self-check: `current-context` printed a work cluster. What do you type to get back to practice?
> `kubectl config use-context k3d-ripperdoc`

### k3s server also runs app pods
❌ · last slip: skipped

```text
k3s server = control plane + schedulable worker (by default)
full k8s   = control-plane nodes tainted, so app pods avoid them
```
- An app pod on `server-0` in k3s is normal. That's how a single-node k3s cluster works.
- To keep apps off a k3s server, give it a taint (`--node-taint CriticalAddonsOnly=true:NoExecute`).

> [!info]- New to this?
> A **taint** is a "keep out" sign on a node. Pods won't be scheduled there unless they explicitly tolerate it. Full Kubernetes installs usually taint control-plane nodes, so only system pods run there. k3s skips that by default to keep small clusters useful.

> [!question]- Self-check: one-node k3s cluster, you deploy `web`. Where does it run?
> On the server node. It's the only node, and k3s servers accept app pods.

## Parked

_Empty._

## Cleared

- k3s vs k3d: k3s is Kubernetes, k3d runs k3s nodes in Docker · cleared 2026-12-12
- Pod containers: one pod = one node, containers share `localhost` · cleared 2026-12-12

## Links

- ⬆ [[Mikoshi/Ripperdoc/K3s/K3s|K3s]]
- [[Mikoshi/Ripperdoc/K3s/Quiz|Quiz]]: the live Review Queue
