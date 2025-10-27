#!/bin/bash

# This script creates an ArgoCD Application in the control-plane Kubernetes cluster to deploy the Elastic Cloud on Kubernetes (ECK) operator in the data-plane cluster.
# Note the usage of `name: kind-data-plane` under `destination` to specify the target cluster.

cat <<EOF | kubectl --context=kind-control-plane apply -f -
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: elastic-operator
  namespace: argocd
spec:
  destination:
    namespace: elastic-system
    name: kind-data-plane
  project: default
  source:
    chart: eck-operator
    repoURL: https://helm.elastic.co
    targetRevision: 3.1.0
  syncPolicy:
    automated:
      selfHeal: true
      prune: true
    syncOptions:
      - CreateNamespace=true
EOF