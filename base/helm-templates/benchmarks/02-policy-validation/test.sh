#!/bin/sh
set -eu

CODE_FILE="${1:-$(dirname "$0")/code.yaml}"
WORK_DIR="${2:-$(mktemp -d)}"
CHART_DIR="$WORK_DIR/chart-02"

mkdir -p "$CHART_DIR/templates"
cat > "$CHART_DIR/Chart.yaml" <<'EOF'
apiVersion: v2
name: policy-validation
version: 0.1.0
EOF
cp "$CODE_FILE" "$CHART_DIR/templates/manifest.yaml"

helm template demo "$CHART_DIR" \
  --set environment=dev --set port=8080 --set replicas=1 \
  --set runAsNonRoot=true --set runAsUser=10001 --set-string imageTag=v1.4.2 >/dev/null

helm template demo "$CHART_DIR" \
  --set environment=prod --set port=8443 --set replicas=3 \
  --set runAsNonRoot=true --set runAsUser=10001 --set-string imageTag=v1.4.2 >/dev/null

! helm template demo "$CHART_DIR" \
  --set environment=prod --set port=0 --set replicas=3 \
  --set runAsNonRoot=true --set runAsUser=10001 --set-string imageTag=v1.4.2 >/dev/null 2>&1

! helm template demo "$CHART_DIR" \
  --set environment=prod --set port=70000 --set replicas=3 \
  --set runAsNonRoot=true --set runAsUser=10001 --set-string imageTag=v1.4.2 >/dev/null 2>&1

! helm template demo "$CHART_DIR" \
  --set environment=prod --set port=8080 --set replicas=1 \
  --set runAsNonRoot=true --set runAsUser=10001 --set-string imageTag=v1.4.2 >/dev/null 2>&1

! helm template demo "$CHART_DIR" \
  --set environment=prod --set port=8080 --set replicas=3 \
  --set runAsNonRoot=true --set runAsUser=0 --set-string imageTag=v1.4.2 >/dev/null 2>&1

! helm template demo "$CHART_DIR" \
  --set environment=prod --set port=8080 --set replicas=3 \
  --set runAsNonRoot=false --set runAsUser=10001 --set-string imageTag=v1.4.2 >/dev/null 2>&1

! helm template demo "$CHART_DIR" \
  --set environment=prod --set port=8080 --set replicas=3 \
  --set runAsNonRoot=true --set runAsUser=10001 --set-string imageTag="" >/dev/null 2>&1

printf 'pass\n'
