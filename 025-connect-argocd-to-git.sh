#!/bin/bash

# This script creates an ArgoCD Application in the control-plane Kubernetes cluster to deploy Elastic CRs from the previously configured Git repository.
# Note the usage of `name: kind-data-plane` under `destination` to specify the target cluster.

cat <<EOF | kubectl --context=kind-control-plane apply -f -
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: eck-crs-from-git
  namespace: argocd
spec:
  destination:
    namespace: elastic-system
    name: kind-data-plane
  project: default
  source:
    directory:
      jsonnet: {}
      recurse: true
    path: ./
    repoURL: git@github.com:LolloneS/ECK-GitOps.git
    targetRevision: HEAD
  syncPolicy:
    automated:
      selfHeal: true
      prune: true
    syncOptions:
      - CreateNamespace=true
EOF