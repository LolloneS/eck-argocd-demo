#!/bin/bash

# This script sets up port forwarding to access the ArgoCD server running in the control-plane Kubernetes cluster.
# This is needed both for accessing the ArgoCD web UI and for the ArgoCD CLI to interact with the server.

kubectl --context=kind-control-plane port-forward svc/argocd-server -n argocd 8080:443 > /dev/null 2>&1 &
