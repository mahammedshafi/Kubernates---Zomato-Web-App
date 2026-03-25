# ☸️ Kubernetes Container Orchestration — Zomato Web App

Deploying a containerized Zomato clone web application on Kubernetes (Minikube on AWS EC2) with full orchestration — rolling updates, auto-recovery, scaling, and NodePort access.

## 📌 Project Overview

This project demonstrates Kubernetes container orchestration using Deployment manifests, ReplicaSets, Services, and kubectl CLI for full lifecycle management.

## 🏗️ Architecture

```
                    ┌────────────────────────────┐
                    │       AWS EC2 Instance      │
                    │                            │
                    │  ┌─────────────────────┐   │
                    │  │   Minikube Cluster   │   │
                    │  │                     │   │
                    │  │  ┌───────────────┐  │   │
                    │  │  │  Deployment   │  │   │
                    │  │  │ ┌───┐ ┌───┐  │  │   │
                    │  │  │ │Pod│ │Pod│  │  │   │
                    │  │  │ └───┘ └───┘  │  │   │
                    │  │  │  ReplicaSet  │  │   │
                    │  │  └───────────────┘  │   │
                    │  │         ↑           │   │
                    │  │  NodePort Service   │   │
                    │  └─────────────────────┘   │
                    └────────────────────────────┘
                              ↑
                     External Access :30080
```

## 🛠️ Tools & Technologies

| Tool | Purpose |
|------|---------|
| Kubernetes | Container Orchestration |
| Minikube | Local K8s cluster on EC2 |
| kubectl | CLI for cluster management |
| YAML Manifests | Deployment, Service, ConfigMap |
| Docker | Container runtime |
| AWS EC2 | Host for Minikube cluster |

## 📁 Project Structure

```
3-kubernetes-zomato/
├── Dockerfile                    # App container image
├── k8s/
│   ├── deployment.yaml           # Deployment + ReplicaSet (3 replicas)
│   ├── service.yaml              # NodePort Service (port 30080)
│   └── configmap.yaml            # Environment config
├── scripts/
│   └── kubectl-commands.sh       # All kubectl commands used
├── src/                          # Web app static files
├── nginx.conf                    # Nginx config
└── README.md
```

## ⚙️ Setup Instructions

### Prerequisites
- AWS EC2 (t2.medium minimum — 2 CPU, 2GB RAM)
- Docker installed
- Minikube installed
- kubectl installed

### Step 1 — Start Minikube
```bash
minikube start --driver=docker
minikube status
```

### Step 2 — Build & Push Docker Image
```bash
docker build -t mahammedshafi/zomato-app:latest .
docker push mahammedshafi/zomato-app:latest
```

### Step 3 — Deploy to Kubernetes
```bash
kubectl apply -f k8s/configmap.yaml
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
```

### Step 4 — Verify Deployment
```bash
kubectl get pods
kubectl get deployments
kubectl get services
```

### Step 5 — Access the App
```bash
minikube service zomato-service --url
# Access on: http://<EC2-PUBLIC-IP>:30080
```

## 📊 Key Kubernetes Concepts Demonstrated

| Concept | Implementation |
|---------|---------------|
| Deployment | Manages Pod lifecycle |
| ReplicaSet | Maintains 3 replicas |
| Rolling Update | Zero-downtime updates |
| Auto-Recovery | Pod restarts on failure |
| NodePort Service | External access on port 30080 |
| ConfigMap | Externalized configuration |
| Resource Limits | CPU & Memory constraints |
| Health Probes | Liveness & Readiness checks |

## 🔄 Rolling Update (Zero Downtime)

```bash
# Update to new image version
kubectl set image deployment/zomato-deployment zomato-container=mahammedshafi/zomato-app:v2

# Monitor rollout
kubectl rollout status deployment/zomato-deployment

# Rollback if needed
kubectl rollout undo deployment/zomato-deployment
```

## 📈 Scaling

```bash
# Scale up
kubectl scale deployment zomato-deployment --replicas=5

# Scale down
kubectl scale deployment zomato-deployment --replicas=2
```
