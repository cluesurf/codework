#!/bin/sh
set -eu

CODE_FILE="${1:-$(dirname "$0")/code.yaml}"
WORK_DIR="${2:-$(mktemp -d)}"
CHART_DIR="$WORK_DIR/chart-03"

mkdir -p "$CHART_DIR/templates"
cat > "$CHART_DIR/Chart.yaml" <<'EOF'
apiVersion: v2
name: dependency-dag
version: 0.1.0
EOF
cp "$CODE_FILE" "$CHART_DIR/templates/manifest.yaml"

RENDERED="$(helm template demo "$CHART_DIR")"

printf '%s\n' "$RENDERED" | yq -e 'select(document_index == 0) |
  .metadata.annotations["dag.example.io/stage"] == "compile" and
  .metadata.annotations["helm.sh/hook-weight"] == "1" and
  .metadata.annotations["dag.example.io/depends-on"] == "" and
  .metadata.annotations["dag.example.io/outputs"] == "build/app.bin"
' >/dev/null

printf '%s\n' "$RENDERED" | yq -e 'select(document_index == 1) |
  .metadata.annotations["dag.example.io/stage"] == "test" and
  .metadata.annotations["helm.sh/hook-weight"] == "2" and
  .metadata.annotations["dag.example.io/depends-on"] == "compile" and
  .metadata.annotations["dag.example.io/outputs"] == "build/test-report.json"
' >/dev/null

printf '%s\n' "$RENDERED" | yq -e 'select(document_index == 2) |
  .metadata.annotations["dag.example.io/stage"] == "package" and
  .metadata.annotations["helm.sh/hook-weight"] == "3" and
  .metadata.annotations["dag.example.io/depends-on"] == "compile,test" and
  .metadata.annotations["dag.example.io/outputs"] == "dist/service-1.0.0.tar.gz"
' >/dev/null

printf 'pass\n'
