---
title: L1 What Is a Cluster
source: "[[K3s Lessons]]"
tags: [ripperdoc, k3s]
created: 2026-12-08
status: active
level: 1 — Street Kid
---

## Description

Level 1 lesson. Kubernetes runs your containers across a group of machines and keeps them running. This level covers the vocabulary (cluster, node, pod), what k3s and k3d are, and your first three commands.

## Notes

### Setup (one time)

Create a practice cluster with k3d: one server and two agents. k3d switches `kubectl` to it automatically.

```bash
k3d cluster create ripperdoc --agents 2
kubectl config current-context    # should print: k3d-ripperdoc
```

> [!warning] Check the context first
> `kubectl` talks to whichever cluster the current context points at. Before you practice, make sure it says `k3d-ripperdoc` and not a work cluster. Switch with `kubectl config use-context k3d-ripperdoc`.

Pause when you're done with `k3d cluster stop ripperdoc` and resume with `k3d cluster start ripperdoc`.

### 1. The three nouns

| Thing | What it is | Analogy |
|---|---|---|
| **Cluster** | A group of machines that Kubernetes runs as one system | The whole data center |
| **Node** | One machine in the cluster (real, a VM or, in k3d, a container) | One server rack |
| **Pod** | The smallest thing Kubernetes runs: a wrapper around one or more containers | One app instance |

They nest: a cluster has nodes, and nodes run pods. You tell Kubernetes *what* you want running, and it picks the node.

### 2. Container vs pod

- A **container** is one process image (nginx, postgres, your app), the same thing Docker runs.
- A **pod** wraps one or more containers. Containers in the same pod share one IP address and can share storage. They always land on the same node together.
- Most pods hold exactly one container. Kubernetes never runs a bare container. It always runs a pod.

### 3. Who's in charge

| Role | Kubernetes name | k3s name | Job |
|---|---|---|---|
| Brain | Control plane | **server** | Runs the API server, stores cluster state, decides where pods go |
| Muscle | Worker node | **agent** | Runs the pods it's given |

`kubectl` is only a client. Every command is a request to the **API server** on the control plane. (In k3s, a server can also run pods.)

### 4. What k3s and k3d are

- **k3s**: a full, certified Kubernetes packed into one small binary. It's built for small servers, edge devices and labs. It ships with built-in parts you'd normally install yourself:

| Built-in | Job |
|---|---|
| containerd | Runs the containers (no Docker needed) |
| CoreDNS | DNS names inside the cluster |
| Traefik | Ingress: routes outside web traffic to apps |
| ServiceLB | Makes `LoadBalancer` services work without a cloud provider |
| local-path | Storage on the node's disk |
| SQLite | Stores cluster state on a single server (etcd optional) |

- **k3d**: a tool that runs k3s *inside Docker*. Each node is a Docker container. It's great for practice because clusters are cheap to create and throw away.

### 5. First commands

```bash
kubectl config current-context   # which cluster am I talking to?
kubectl get nodes                # list the machines
kubectl get pods                 # list pods in the default namespace
```

Typical `get nodes` output (your ages and version will differ):

```
NAME                     STATUS   ROLES                  AGE   VERSION
k3d-ripperdoc-agent-0    Ready    <none>                 2m    v1.35.5+k3s1
k3d-ripperdoc-agent-1    Ready    <none>                 2m    v1.35.5+k3s1
k3d-ripperdoc-server-0   Ready    control-plane,master   2m    v1.35.5+k3s1
```

- `STATUS Ready` = the node is healthy and can take pods
- `ROLES control-plane` = the server. `<none>` = an agent
- `VERSION` shows the Kubernetes version plus `+k3s1`, so you know it's k3s

On a fresh cluster, `kubectl get pods` prints `No resources found in default namespace.` That's normal. The system pods live in another namespace (Level 2).

### Cheat line

cluster = machines run as one · node = one machine · pod = 1+ containers sharing an IP · server = brain · agent = muscle · `kubectl` = client for the API server

### Self-check

> [!question]- What's the smallest thing Kubernetes runs: a container or a pod?
> A pod. Containers always run inside a pod, even when it's just one.

> [!question]- Two containers are in the same pod. Can they reach each other on `localhost`?
> Yes. Containers in one pod share one IP and network, so `localhost` works between them.

> [!question]- In k3s terms, what's the difference between a server and an agent?
> The server runs the control plane (API server, state, scheduling). An agent is a worker that only runs pods.

> [!question]- `kubectl get nodes` lists four "machines", but you only have one laptop. Why?
> You're on k3d: each node is a Docker container on your laptop.

### Try it

1. `kubectl get nodes`: find the server and the agents by their ROLES
2. `docker ps --filter name=k3d-ripperdoc`: see that every node is a container. The extra `serverlb` container is k3d's load balancer, not a node
3. Run a pod, look at it, then remove it:
   ```bash
   kubectl run hello --image=nginx
   kubectl get pods          # wait for STATUS Running, READY 1/1
   kubectl delete pod hello
   ```
4. Peek ahead: `kubectl get pods -A` shows the k3s built-ins (coredns, traefik, local-path, metrics-server) running in `kube-system`

## Links

- ⬆ [[K3s Lessons]]
