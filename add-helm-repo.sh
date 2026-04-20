#!/usr/bin/env bash

docker run -d --name helm-repo -p 5500:8000 -v ./helm-repo:/helm-repo -w /helm-repo python:3-alpine python3 -m http.server > /dev/null
sleep 2 && helm repo add local http://localhost:5500
