#!/usr/bin/env bash

set -Eeuo pipefail
IFS=$'\n\t'

if [[ "${DEBUG:-0}" == "1" ]]; then
  set -x
fi

trap 'echo "[ERROR] Line $LINENO: $BASH_COMMAND failed (exit code: $?)" >&2' ERR

ctlptl delete registry ctlptl-registry
ctlptl delete cluster kind-k8s
