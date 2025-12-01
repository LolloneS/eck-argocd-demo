#!/bin/bash

# This script sets up port forwarding to access the Kibana instance running in the data-plane Kubernetes cluster.

# Wait for the Kibana pod to be in Running state
echo "⏳ Waiting for Kibana pod to be in Running state..."

until kubectl --context=kind-data-plane get pods -l kibana.k8s.elastic.co/name=quickstart -n elastic-system | grep -m 1 Running > /dev/null 2>&1; do
  echo "⏳ Kibana pod is not ready yet. Waiting..."
  sleep 2
done
echo "🚀 Setting up port forwarding to Kibana at https://localhost:5601"
kubectl --context=kind-data-plane port-forward svc/quickstart-kb-http -n elastic-system 5601:5601 > /dev/null 2>&1 &
