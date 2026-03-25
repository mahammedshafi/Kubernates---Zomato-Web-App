# 🚀 Kubernetes Deployment of Zomato Web Application

## 📌 Project Overview

This project demonstrates deploying a containerized Zomato web application on Kubernetes using Deployment and Service objects.

👉 This simulates a real-world container orchestration system used in production environments.

---

## 🔄 Architecture Flow

User → Kubernetes Service → Pods → Deployment → Cluster

---

## 🛠 Tools & Technologies

* Kubernetes (Minikube / AWS EC2)
* Docker (Containerization)
* kubectl (Cluster management)
* YAML (Configuration files)
* AWS EC2 (Hosting)

---

## 📁 Project Structure

deployment.yaml → Defines Pods & ReplicaSets
service.yaml → Exposes application
Dockerfile → Builds container image

---

## ⚙️ Step-by-Step Implementation

### 🔹 Step 1: Setup Kubernetes Cluster

* Install Minikube or use AWS EC2
* Start cluster:
  minikube start

---

### 🔹 Step 2: Build Docker Image

```bash
docker build -t zomato-app .
```

---

### 🔹 Step 3: Push Image to DockerHub

```bash
docker tag zomato-app your-dockerhub-username/zomato-app
docker push your-dockerhub-username/zomato-app
```

---

### 🔹 Step 4: Create Deployment

```bash
kubectl apply -f deployment.yaml
```

---

### 🔹 Step 5: Verify Pods

```bash
kubectl get pods
```

---

### 🔹 Step 6: Expose Service

```bash
kubectl apply -f service.yaml
```

---

### 🔹 Step 7: Access Application

```bash
minikube service <service-name>
```

---

## 📷 Proof of Execution

(Add screenshots here)

* kubectl get pods output
* kubectl get services output
* Running application in browser

---

## 🎯 Key Features

* Automated container orchestration
* Self-healing pods
* Scalable deployment using replicas
* Service-based load balancing

---

## 🚀 Real-World Use Case

This project represents how companies deploy scalable applications using Kubernetes in production environments.

---

## 📌 Conclusion

This project demonstrates how Kubernetes manages containerized applications with high availability, scalability, and fault tolerance.

