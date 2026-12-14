---
title: K3s Debrief
source: "[[Mikoshi/Ripperdoc/K3s/K3s|K3s]]"
tags: [ripperdoc, k3s, jacked-in]
created: 2026-12-08
status: active
---

## Description

Read this before you jack in. It mirrors the [[Mikoshi/Ripperdoc/K3s/Quiz#Review Queue|Review Queue]]: start with Focus, then answer each self-check in your head before you peek.

Built from: [[2026-12-13 K3s Quiz]]

## Focus

1. `kubectl get pods -o wide` ❌ ❌ ❌ ❌ ❌
2. k3s server also runs app pods ❌ ❌ 🟡
3. kubectl = client → API server ❌ 🟡 ✅ ❌ ✅ (one ✅ from clearing)

## Notes

### `kubectl get pods -o wide`: show IP and node
❌ ❌ ❌ ❌ ❌ · last slip: answered `-A` (more rows, not more columns) · ⚡ preview

```bash
kubectl get pods -o wide      # adds IP and NODE columns
kubectl get pods -A -o wide   # every namespace, with IPs and nodes
```
- `-o` = output format: `wide` = more columns, `yaml` = the full object.
- `-A` = all namespaces: more rows, same columns.

> [!info]- New to this?
> Plain `get pods` shows only NAME, READY, STATUS, RESTARTS and AGE. `-o wide` adds **IP** (the pod's address) and **NODE** (which machine it's on), plus NOMINATED NODE and READINESS GATES, which are usually `<none>`.
> ```
> NAME    READY   STATUS    RESTARTS   AGE   IP          NODE
> hello   1/1     Running   0          30s   10.42.1.5   k3d-ripperdoc-agent-0
> ```

> [!question]- Self-check: a pod is acting weird and you suspect one bad node. Which flag shows which node it's on?
> `-o wide`, which adds the NODE column.

### k3s server also runs app pods
❌ ❌ 🟡 · last slip: said only the server could take the app; didn't name server / agent

```text
k3s server = control plane + schedulable worker (by default)
k3s agent  = worker only: where app pods mostly land
full k8s   = control-plane nodes tainted, so app pods avoid them
```
- In k3s, **every** Ready node can run app pods: server and agents alike.
- To keep apps off a k3s server, give it a taint (`--node-taint node-role.kubernetes.io/control-plane:NoSchedule`).

> [!info]- New to this?
> A **taint** is a "keep out" sign on a node. Pods won't be scheduled there unless they explicitly tolerate it. Full Kubernetes installs usually taint control-plane nodes, so only system pods run there. k3s skips that by default to keep small clusters useful.

> [!question]- Self-check: 1 server + 2 agents, you deploy 3 `web` pods. Which nodes could they land on?
> Any of the three. The agents are the usual workers, and the k3s server accepts app pods too.

### Traefik = k3s built-in Ingress
❌ ✅ 🟡 🟡 · last slip: named Traefik, but called it "a server"

```
browser → svclb-traefik (ServiceLB: opens 80/443) → traefik (Ingress controller: routes by host/path) → app
```
- Ingress = the routing rules. **Ingress controller** = the program that reads them and routes. Traefik is that program.
- k3s ships Traefik. Full Kubernetes ships no Ingress controller.

> [!info]- New to this?
> | Built-in | Job |
> |---|---|
> | CoreDNS | DNS inside the cluster |
> | Traefik | Ingress controller: outside web traffic → apps |
> | ServiceLB (`svclb-*`) | `LoadBalancer` services without a cloud |
> | local-path | storage on the node's disk |

> [!question]- Self-check: what's the difference between an Ingress and an Ingress controller?
> Ingress = rules ("shop.local → web"). Controller = the thing that enforces them (Traefik in k3s).

### kubectl = client → API server
❌ 🟡 ✅ ❌ ✅ · last slip: said "the node" before naming the server node

```
kubectl  --HTTP request-->  API server (port 6443, on the k3s server node)
```
- kubectl talks **only** to the API server, never to nodes or pods directly.
- `connection ... :6443 was refused` = API server down. Pods keep running; you're just blind.

> [!question]- Self-check: if you uninstall kubectl from your laptop, do the pods in the cluster stop?
> No. kubectl is just a client. The cluster runs on its own.

### Cluster → node → pod
❌ ❌ ✅ 🟡 ✅ · last slip: said what each holds, not what each is

```
cluster   = the whole system: control plane + all nodes
node      = one machine (VM, server, or a Docker container in k3d)
pod       = smallest unit k8s runs; 1+ containers, one IP
container = a running instance of an image
```
- A node is a **machine** and a pod is a **workload**. Machines hold pods, never the reverse.

> [!question]- Self-check: your app is running. Which of the three is it running *in*, and which one decides where it goes?
> It runs in a pod, and the pod sits on a node. The cluster's control plane picks the node.

### k3d `serverlb` isn't a node
🟡 🟡 ✅ · last slip: named `serverlb` right, but still counted it as a node

```
k3d-<name>-server-0     → node (rancher/k3s image)
k3d-<name>-agent-0/1    → nodes (rancher/k3s image)
k3d-<name>-serverlb     → NOT a node (k3d-proxy image)
```
- Count only the `rancher/k3s` containers. `serverlb` is a proxy that gives kubectl and mapped ports one stable address.

> [!question]- Self-check: `docker ps` shows server-0, agent-0, agent-1, agent-2 and serverlb. How many nodes does `kubectl get nodes` list?
> 4. Every container except `serverlb`.

### containerd runs pods; k3d's Docker runs nodes
❌ · last slip: skipped containerd; said Docker runs the pods

```text
Docker (laptop) → k3d-*-agent-0 (node container) → containerd → pod → app container
```
- k3s ships **containerd** as its runtime, inside the binary.
- In k3d, Docker only runs the **nodes**. Pods never show up in `docker ps`.

> [!info]- New to this?
> Kubernetes doesn't start containers itself. Each node has a **container runtime** that does that. Full k8s lets you choose one; k3s bundles containerd. k3d just wraps each k3s node in a Docker container, so you get containers (pods) inside containers (nodes).

> [!question]- Self-check: k3d cluster with 2 agents, you run 20 pods. Roughly how many containers does `docker ps` show?
> 4 (server, 2 agents, serverlb). The 20 pods live inside the nodes, under containerd.

## Parked

_Empty._

## Cleared

- `kubectl config use-context`: switch context; `--context` for one command only · cleared 2026-12-13
- `kubectl config current-context`: which cluster am I on; check before deleting · cleared 2026-12-13
- k3s vs k3d: k3s is Kubernetes, k3d runs k3s nodes in Docker · cleared 2026-12-12
- Pod containers: one pod = one node, containers share `localhost` · cleared 2026-12-12

## Links

- ⬆ [[Mikoshi/Ripperdoc/K3s/K3s|K3s]]
- [[Mikoshi/Ripperdoc/K3s/Quiz|Quiz]]: the live Review Queue
