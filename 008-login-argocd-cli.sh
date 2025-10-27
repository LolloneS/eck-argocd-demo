#!/bin/bash

# This script logs into the ArgoCD server using the ArgoCD CLI.
# It uses the admin credentials retrieved from the control-plane Kubernetes cluster.

argocd login --kube-context=kind-control-plane localhost:8080 --insecure --username admin --password $(kubectl --context=kind-control-plane -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d)