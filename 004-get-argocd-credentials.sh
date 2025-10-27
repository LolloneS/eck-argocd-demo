# !/bin/bash
set -euo pipefail

# This script retrieves and displays the ArgoCD admin credentials from the control-plane Kubernetes cluster.

# Wait until there is a secret named argocd-initial-admin-secret in the argocd namespace
echo "⏳ Waiting for ArgoCD to be ready..."
until kubectl --context=kind-control-plane -n argocd get secret argocd-initial-admin-secret > /dev/null 2>&1; do
  echo "⏳ ArgoCD is not ready yet. Waiting..."
  sleep 2
done

echo "--- ARGOCD CREDENTIALS ---"
echo "Username: admin"
printf "Password: " 
kubectl --context=kind-control-plane -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d
echo

