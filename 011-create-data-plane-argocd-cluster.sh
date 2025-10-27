#!/bin/bash

# This script adds the data-plane Kubernetes cluster to ArgoCD running in the control-plane cluster.
# It is a bit hacky because we are running two KinD clusters on the same machine. Networking is fun :)
# Ignore this script if you are not using two KinD clusters on the same machine.


# This command will eventually fail, but will create the necessary resources in the data-plane cluster.
echo "y" | argocd cluster add kind-data-plane

BEARER_TOKEN=$(kubectl --context=kind-data-plane -n kube-system get secret argocd-manager-long-lived-token -o jsonpath='{.data.token}' | base64 -d)
CA_CERT=$(kubectl --context=kind-data-plane -n kube-system get secret argocd-manager-long-lived-token -o jsonpath='{.data.ca\.crt}')

kubectl --context=kind-control-plane create secret generic data-plane-cluster-secret \
  -n argocd \
  --from-literal=name=kind-data-plane \
  --from-literal=server=https://data-plane-control-plane:6443 \
  --from-literal=config="{\"bearerToken\":\"$BEARER_TOKEN\",\"tlsClientConfig\":{\"insecure\":false,\"caData\":\"$CA_CERT\"}}"

kubectl --context=kind-control-plane label secret data-plane-cluster-secret \
  -n argocd "argocd.argoproj.io/secret-type=cluster"