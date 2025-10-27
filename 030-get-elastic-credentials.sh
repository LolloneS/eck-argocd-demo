#!/bin/bash

# This script retrieves and displays the Elastic user credentials for the Elasticsearch cluster deployed in the data-plane Kubernetes cluster.

# Wait until the secret named quickstart-es-elastic-user is created in the elastic-system namespace
echo "⏳ Waiting for Elastic user secret to be created..."
until kubectl --context=kind-data-plane get secret quickstart-es-elastic-user -n elastic-system > /dev/null 2>&1; do
  echo "⏳ Elastic user secret is not ready yet. Waiting..."
  sleep 2
done

echo "--- ELASTIC USER CREDENTIALS ---"	
echo "Username: elastic"
printf "Password: "
kubectl --context=kind-data-plane get secret quickstart-es-elastic-user -n elastic-system -o yaml | yq .data.elastic | base64 --decode
echo
