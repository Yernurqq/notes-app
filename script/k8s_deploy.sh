#!/usr/bin/env bash

set -euo pipefail

# 1
curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-linux-amd64
sudo install minikube-linux-amd64 /usr/local/bin/minikube

# 2
minikube start

# 3
kubectl apply -f k8s/configmap_Lucky.yaml
kubectl apply -f k8s/secret_Lucky.yaml

kubectl apply -f k8s/postgres_Lucky.yaml

kubectl apply -f k8s/deployment_Lucky.yaml
kubectl apply -f k8s/service_Lucky.yaml

kubectl apply -f k8s/hpa_Lucky.yaml

# 4
kubectl get pods
kubectl get svc

# 5
minikube service notes-service --url

# 6
curl -u admin:admin123 http://<MINIKUBE_IP>:30080/notes
