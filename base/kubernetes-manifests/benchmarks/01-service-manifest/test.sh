#!/bin/sh
set -eu

CODE_FILE="${1:-$(dirname "$0")/code.yaml}"

yq -e 'select(document_index == 0) |
  .kind == "Deployment" and
  .metadata.namespace == "dev" and
  .spec.replicas == 1 and
  .spec.template.spec.containers[0].ports[0].containerPort == 8080 and
  .spec.template.spec.containers[0].resources.limits.memory == "512Mi" and
  .spec.template.spec.containers[0].readinessProbe.httpGet.path == "/healthz" and
  .spec.template.spec.containers[0].readinessProbe.periodSeconds == 15
' "$CODE_FILE" >/dev/null

yq -e 'select(document_index == 1) |
  .kind == "Deployment" and
  .metadata.namespace == "prod" and
  .spec.replicas == 3 and
  .spec.template.spec.containers[0].ports[0].containerPort == 8080 and
  .spec.template.spec.containers[0].resources.limits.memory == "2048Mi" and
  .spec.template.spec.containers[0].readinessProbe.httpGet.path == "/healthz" and
  .spec.template.spec.containers[0].readinessProbe.periodSeconds == 5 and
  .spec.template.spec.containers[0].readinessProbe.failureThreshold == 5
' "$CODE_FILE" >/dev/null

yq -e 'select(document_index == 2) |
  .kind == "Service" and
  .spec.ports[0].port == 8080
' "$CODE_FILE" >/dev/null

printf 'pass\n'
