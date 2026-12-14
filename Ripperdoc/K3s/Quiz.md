---
title: Quiz
source: "[[Mikoshi/Ripperdoc/K3s/K3s|K3s]]"
tags: [ripperdoc, k3s, jacked-in]
created: 2026-12-08
---

# K3s Quiz

Adaptive Kubernetes practice from zero, through k3s. Claude follows [[Mikoshi/Ripperdoc/K3s/CLAUDE|CLAUDE.md]] to run sessions and updates this note after each one.
Read the lesson for your level in [[K3s Lessons]], review [[K3s Debrief]], then say **"jack in k3s"**.

---

## Current Status

| Field | Value |
|---|---|
| Current level | 1 — Street Kid |
| Current lesson | [[L1 What Is a Cluster]] |
| Sessions at this level | 5 |
| Streak (≥80%) | 0 |
| Streak (<50%) | 0 |
| ⚡ Preview hits at level | 0 |
| Total sessions | 5 |
| Last session | [[2026-12-13 K3s Quiz]] (67%) |

| Say | Runs |
|---|---|
| "jack in k3s" | Full mix at current level |
| "jack in k3s <topic>" | That topic only (e.g. "pods", "nodes", "logs", "services") |
| "k3s lesson" | Walk me through the current lesson before quizzing |

---

## Review Queue

Commands and concepts I missed. An item clears after 2 ✅ in separate sessions.

| Command / Concept | Level | Times missed | ✅ since | Last seen |
|---|---|---|---|---|
| `get pods -o wide` (⚡ preview) | 2 | 5 | 0 | 2026-12-13 |
| k3s server also runs app pods (server vs agent) | 1 | 3 | 0 | 2026-12-13 |
| Traefik = k3s built-in Ingress | 1 | 3 | 0 | 2026-12-13 |
| kubectl = client → API server | 1 | 3 | 1 | 2026-12-13 |
| cluster → node → pod (what each is) | 1 | 3 | 1 | 2026-12-13 |
| k3d `serverlb` isn't a node | 1 | 2 | 1 | 2026-12-13 |
| containerd runs pods; k3d's Docker runs nodes | 1 | 1 | 0 | 2026-12-13 |

### Parked

Queue overflow. Not quizzed, not cleared. Returns when the queue has room, most-missed first.

| Command / Concept | Level | Times missed | ✅ since | Last seen |
|---|---|---|---|---|

---

## Syllabus

Practice cluster: `k3d cluster create ripperdoc --agents 2` (context `k3d-ripperdoc`). Main tool: `kubectl`.

### Level 1 — Street Kid · What is a cluster
- Cluster, node, pod: what each one is and how they nest
- Container vs pod: a pod wraps one or more containers that share an IP and storage
- Control plane (k3s "server") vs worker (k3s "agent"); the API server is what `kubectl` talks to
- What k3s is: a lightweight Kubernetes in one binary, with built-ins (containerd, CoreDNS, Traefik, local-path, ServiceLB)
- What k3d is: k3s nodes running as Docker containers
- First commands: `kubectl get nodes`, `kubectl get pods`, `kubectl config current-context`

### Level 2 — Punk · Looking around
- `get`, `describe`, `logs` (`-f`, `--tail`), `get -o wide` / `-o yaml`
- Namespaces: `-n`, `-A`, `kube-system`, `default`; `get ns`
- Reading `get pods` output: NAME, READY (`1/1`), STATUS, RESTARTS, AGE
- Short names (`po`, `svc`, `deploy`, `ns`) and `kubectl api-resources`
- Pod lifecycle words: Pending, ContainerCreating, Running, Completed, Error
- `kubectl run` for a throwaway pod, and `kubectl delete`

### Level 3 — Merc · Deployments
- Why you don't run bare pods: ReplicaSets and self-healing
- Deployment → ReplicaSet → Pod; `kubectl create deployment`
- `scale`, `rollout status/history/undo/restart`, `set image`
- Labels and selectors: `-l app=web`, `--show-labels`, how a Deployment finds its pods
- `exec -it … -- sh`, `port-forward`, `cp`
- `apply -f` vs `create`, `--dry-run=client -o yaml` to generate YAML, first look at a manifest

### Level 4 — Solo · Talking to apps
- Services: ClusterIP, NodePort, LoadBalancer (ServiceLB in k3s), `port` vs `targetPort`
- How a Service finds pods (selector → endpoints), `get endpoints`
- DNS: `svc`, `svc.ns`, `svc.ns.svc.cluster.local` (CoreDNS)
- Ingress with Traefik (the k3s default), k3d port mapping
- ConfigMaps and Secrets: create them, use them as env vars or files; base64 isn't encryption
- Volumes and PVCs with the k3s `local-path` provisioner

### Level 5 — Netrunner · Triage
- Reading `describe` Events, `get events --sort-by=.lastTimestamp`
- Pending (no resources, PVC not bound), ImagePullBackOff, CrashLoopBackOff, OOMKilled, CreateContainerConfigError
- `logs --previous`, `-c container` for multi-container pods
- Probes: liveness, readiness, startup, and what a failing one looks like
- Requests and limits; `kubectl top` (metrics-server is built into k3s)
- A triage routine: get → describe → logs → events

### Level 6 — Fixer · Writing it yourself
- Deployment + Service + Ingress YAML from scratch
- Helm: `helm install/upgrade/list`, values files; the k3s `HelmChart` CRD
- Kustomize basics (`kubectl apply -k`)
- `-o jsonpath` and `custom-columns` for scripting
- Basic RBAC: ServiceAccount, Role, RoleBinding, `kubectl auth can-i`
- Jobs and CronJobs

### Level 7 — Legend · Running k3s
- `systemctl status k3s` / `k3s-agent`, `journalctl -u k3s`
- Server vs agent install, `K3S_URL` and the node token for joining
- `/var/lib/rancher/k3s`, auto-deploy from `server/manifests/`
- `k3s kubectl`, `k3s crictl`, `k3s ctr`; kubeconfig at `/etc/rancher/k3s/k3s.yaml`
- `cordon`, `drain`, `uncordon` for node maintenance
- Datastore: SQLite default vs embedded etcd, `k3s etcd-snapshot`, upgrades

---

## Session Log

Newest first. Full details live in [[K3s Results]].

| Date | Level | Score | Change | Note |
|---|---|---|---|---|
| [[2026-12-13 K3s Quiz\|2026-12-13]] | 1 — Street Kid | 6/9 (67%) | none | Cleared `current-context` + `use-context`. Nouns and serverlb ✅. Missed server vs agent, containerd, Traefik's kind |
| [[2026-12-12 K3s Quiz\|2026-12-12]] | 1 — Street Kid | 5.5/9 (61%) | none | Context commands ✅. Cleared k3s vs k3d, pod `localhost`. Missed API server, Traefik, server runs pods |
| [[2026-12-10 K3s Quiz\|2026-12-10]] | 1 — Street Kid | 6.5/9 (72%) | none | Vocab clicked. Missed `config current-context`/`use-context`, serverlb, `-o wide` |
| [[2026-12-09 K3s Quiz\|2026-12-09]] | 1 — Street Kid | 4.5/9 (50%) | none | Strong on reading output. Missed k3s vs k3d, Traefik, node/pod order |
| [[2026-12-08 K3s Quiz\|2026-12-08]] | 1 — Street Kid | 6/9 (67%) | none | First session. Missed context, kubectl/API server, the three nouns |
