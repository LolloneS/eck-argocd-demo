# This script creates two Kubernetes clusters using KinD (Kubernetes in Docker).
# We will use these clusters for testing purposes.
# The control-plane cluster will host ArgoCD, and the data-plane cluster will host the applications (elastic-operator, and Elastic Stack components).

kind create cluster --name control-plane
kind create cluster --name data-plane
