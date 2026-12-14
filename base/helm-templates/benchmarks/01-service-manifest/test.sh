#!/bin/sh
set -eu

CODE_FILE="${1:-$(dirname "$0")/code.yaml}"
WORK_DIR="${2:-$(mktemp -d)}"
CHART_DIR="$WORK_DIR/chart-01"

mkdir -p "$CHART_DIR/templates"
cat > "$CHART_DIR/Chart.yaml" <<'EOF'
apiVersion: v2
name: service-manifest
version: 0.1.0
EOF
cp "$CODE_FILE" "$CHART_DIR/templates/manifest.yaml"

DEV_YAML="$(helm template demo "$CHART_DIR" --set environment=dev)"
printf '%s\n' "$DEV_YAML" | yq -e '
  .spec.replicas == 1 and
  .spec.template.spec.containers[0].ports[0].containerPort == 8080 and
  .spec.template.spec.containers[0].resources.limits.memory == "512Mi" and
  .spec.template.spec.containers[0].readinessProbe.httpGet.path == "/healthz" and
  .spec.template.spec.containers[0].readinessProbe.periodSeconds == 15
' >/dev/null

PROD_YAML="$(helm template demo "$CHART_DIR" --set environment=prod)"
printf '%s\n' "$PROD_YAML" | yq -e '
  .spec.replicas == 3 and
  .spec.template.spec.containers[0].resources.limits.memory == "2048Mi" and
  .spec.template.spec.containers[0].readinessProbe.periodSeconds == 5 and
  .spec.template.spec.containers[0].readinessProbe.failureThreshold == 5
' >/dev/null

OVERRIDE_YAML="$(helm template demo "$CHART_DIR" \
  --set environment=prod \
  --set overrides.replicas=5 \
  --set overrides.port=9090 \
  --set overrides.memoryLimitMb=4096 \
  --set overrides.healthcheck.path=/readyz)"
printf '%s\n' "$OVERRIDE_YAML" | yq -e '
  .spec.replicas == 5 and
  .spec.template.spec.containers[0].ports[0].containerPort == 9090 and
  .spec.template.spec.containers[0].resources.limits.memory == "4096Mi" and
  .spec.template.spec.containers[0].readinessProbe.httpGet.path == "/readyz"
' >/dev/null

printf 'pass\n'
