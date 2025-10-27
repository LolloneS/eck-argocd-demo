#!/bin/bash

# This script creates a Git repository secret in ArgoCD in the control-plane Kubernetes cluster.
# The secret contains the GitHub SSH deploy key to access the Git repository hosting the ArgoCD application manifests.

cat <<EOF | kubectl --context=kind-control-plane apply -f -
apiVersion: v1
kind: Secret
metadata:
  name: elastic-crs
  namespace: argocd
  labels:
    argocd.argoproj.io/secret-type: repository
stringData:
  url: git@github.com:LolloneS/ECK-GitOps.git
  # set sshPrivateKey to the value of the .secrets/deploy_key file.
  sshPrivateKey: |
$(sed 's/^/    /' .secrets/deploy_key)
  insecure: "true" # Do not perform a host key check for the server. Defaults to "false"
  enableLfs: "true" # Enable git-lfs for this repository. Defaults to "false"
EOF