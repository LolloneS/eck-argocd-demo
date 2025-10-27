#!/bin/bash
# This script installs ArgoCD in the control-plane Kubernetes cluster.

kubectl --context=kind-control-plane create namespace argocd
kubectl --context=kind-control-plane apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
