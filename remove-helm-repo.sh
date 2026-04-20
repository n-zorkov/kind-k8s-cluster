#!/usr/bin/env bash

helm repo rm local || true
docker rm -f helm-repo > /dev/null
