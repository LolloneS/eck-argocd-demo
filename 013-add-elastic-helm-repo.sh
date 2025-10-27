#!/bin/bash

# This script adds the Elastic Helm repository to ArgoCD in the control-plane Kubernetes cluster.
# This will allow ArgoCD to deploy Elastic Stack components using Helm charts.

cat <<EOF | kubectl --context=kind-control-plane apply -f -
apiVersion: v1
kind: Secret
metadata:
  name: elastic-helm-repo
  namespace: argocd
  labels:
    argocd.argoproj.io/secret-type: repository
stringData:
  url: https://helm.elastic.co
  name: elastic
  type: helm
EOF