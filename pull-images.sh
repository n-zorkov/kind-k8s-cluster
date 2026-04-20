#!/usr/bin/env bash

rm -rf images && mkdir images
docker pull traefik:v3.6.13 && docker save traefik:v3.6.13 | gzip > images/traefik-v3.6.13.tar.gz
docker pull ghcr.io/headlamp-k8s/headlamp:v0.41.0 && docker save ghcr.io/headlamp-k8s/headlamp:v0.41.0 | gzip > images/headlamp-v0.41.0.tar.gz
docker pull kubernetesui/dashboard-api:1.14.0 && docker save kubernetesui/dashboard-api:1.14.0 | gzip > images/dashboard-api-1.14.0.tar.gz
docker pull kubernetesui/dashboard-auth:1.4.0 && docker save kubernetesui/dashboard-auth:1.4.0 | gzip > images/dashboard-auth-1.4.0.tar.gz
docker pull kubernetesui/dashboard-metrics-scraper:1.2.2 && docker save kubernetesui/dashboard-metrics-scraper:1.2.2 | gzip > images/dashboard-metrics-scraper-1.2.2.tar.gz
docker pull kubernetesui/dashboard-web:1.7.0 && docker save kubernetesui/dashboard-web:1.7.0 | gzip > images/dashboard-web-1.7.0.tar.gz
