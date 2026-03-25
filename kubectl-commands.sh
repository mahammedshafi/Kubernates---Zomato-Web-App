#!/bin/bash
# ============================================================
# kubectl-commands.sh — All commands used in this project
# ============================================================

echo "========================================"
echo " Kubernetes Zomato App - kubectl Guide"
echo "========================================"

# ── START MINIKUBE ──────────────────────────────────────────
echo ""
echo "▶️  Start Minikube on AWS EC2"
minikube start --driver=docker

# ── DEPLOY APPLICATION ──────────────────────────────────────
echo ""
echo "🚀 Apply all manifests"
kubectl apply -f k8s/configmap.yaml
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

# ── CHECK STATUS ────────────────────────────────────────────
echo ""
echo "📋 View all resources"
kubectl get all

echo ""
echo "📋 View Pods"
kubectl get pods -o wide

echo ""
echo "📋 View Deployments"
kubectl get deployments

echo ""
echo "📋 View ReplicaSets"
kubectl get replicasets

echo ""
echo "📋 View Services"
kubectl get services

# ── ACCESS APP ──────────────────────────────────────────────
echo ""
echo "🌐 Get NodePort access URL"
minikube service zomato-service --url

# ── LOGS & DEBUGGING ────────────────────────────────────────
echo ""
echo "📄 View Pod logs"
kubectl logs -l app=zomato --tail=50

echo ""
echo "🔍 Describe Deployment"
kubectl describe deployment zomato-deployment

echo ""
echo "🔍 Describe Service"
kubectl describe service zomato-service

echo ""
echo "🔍 Describe a specific Pod"
kubectl describe pod <POD_NAME>

# ── SCALING ─────────────────────────────────────────────────
echo ""
echo "📈 Scale up to 5 replicas"
kubectl scale deployment zomato-deployment --replicas=5

echo ""
echo "📉 Scale down to 2 replicas"
kubectl scale deployment zomato-deployment --replicas=2

# ── ROLLING UPDATE ──────────────────────────────────────────
echo ""
echo "🔄 Rolling update to new image"
kubectl set image deployment/zomato-deployment zomato-container=mahammedshafi/zomato-app:v2

echo ""
echo "📊 Watch rollout status"
kubectl rollout status deployment/zomato-deployment

echo ""
echo "⏪ Rollback to previous version"
kubectl rollout undo deployment/zomato-deployment

# ── CLEANUP ─────────────────────────────────────────────────
echo ""
echo "🗑️  Delete all resources"
kubectl delete -f k8s/

echo ""
echo "⏹️  Stop Minikube"
minikube stop
