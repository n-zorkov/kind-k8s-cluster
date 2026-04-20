#!/usr/bin/env bash

set -Eeuo pipefail
IFS=$'\n\t'

if [[ "${DEBUG:-0}" == "1" ]]; then
  set -x
fi

if [[ "${PULL_IMAGES:-0}" == "1" ]]; then
  . pull-images.sh
fi

trap 'echo "[ERROR] Line $LINENO: $BASH_COMMAND failed (exit code: $?)" >&2' ERR

ctlptl apply -f cfg/ctlptl-cluster.yaml && kubectl apply -f k8s/init/
gunzip -c images/traefik-v3.6.13.tar.gz | docker load && docker tag traefik:v3.6.13 localhost:5050/traefik:v3.6.13 && docker push localhost:5050/traefik:v3.6.13
gunzip -c images/headlamp-v0.41.0.tar.gz | docker load && docker tag ghcr.io/headlamp-k8s/headlamp:v0.41.0 localhost:5050/headlamp-k8s/headlamp:v0.41.0 && \
  docker push localhost:5050/headlamp-k8s/headlamp:v0.41.0
gunzip -c images/dashboard-api-1.14.0.tar.gz | docker load && docker tag kubernetesui/dashboard-api:1.14.0 localhost:5050/kubernetesui/dashboard-api:1.14.0 && \
  docker push localhost:5050/kubernetesui/dashboard-api:1.14.0
gunzip -c images/dashboard-auth-1.4.0.tar.gz | docker load && docker tag kubernetesui/dashboard-auth:1.4.0 localhost:5050/kubernetesui/dashboard-auth:1.4.0 && \
  docker push localhost:5050/kubernetesui/dashboard-auth:1.4.0
gunzip -c images/dashboard-metrics-scraper-1.2.2.tar.gz | docker load && docker tag kubernetesui/dashboard-metrics-scraper:1.2.2 localhost:5050/kubernetesui/dashboard-metrics-scraper:1.2.2 && \
  docker push localhost:5050/kubernetesui/dashboard-metrics-scraper:1.2.2
gunzip -c images/dashboard-web-1.7.0.tar.gz | docker load && docker tag kubernetesui/dashboard-web:1.7.0 localhost:5050/kubernetesui/dashboard-web:1.7.0 && \
  docker push localhost:5050/kubernetesui/dashboard-web:1.7.0

. add-helm-repo.sh
helm install traefik local/traefik -n traefik -f cfg/traefik-values.yaml
helm install headlamp local/headlamp -n kube-system -f cfg/headlamp-values.yaml
helm install kubernetes-dashboard local/kubernetes-dashboard -n kubernetes-dashboard -f cfg/k8s-dashboard-values.yaml
. remove-helm-repo.sh

kubectl apply -f k8s/routes/
kubectl -n default create token admin-account > token.txt
