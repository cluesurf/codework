#!/bin/sh
set -eu

CODE_FILE="${1:-$(dirname "$0")/code.yaml}"
RENDERED="$(docker compose -f "$CODE_FILE" config --format json)"

printf '%s\n' "$RENDERED" | jq -e '
  (.services.compile.depends_on // {} | length) == 0 and
  .services.compile.labels["org.example.outputs"] == "build/app.bin" and
  .services.test.depends_on.compile.condition == "service_completed_successfully" and
  (.services.test.labels["org.example.inputs"] | contains("build/app.bin")) and
  .services.test.labels["org.example.outputs"] == "build/test-report.json" and
  .services.package.depends_on.compile.condition == "service_completed_successfully" and
  .services.package.depends_on.test.condition == "service_completed_successfully" and
  (.services.package.labels["org.example.inputs"] | contains("build/app.bin")) and
  (.services.package.labels["org.example.inputs"] | contains("build/test-report.json")) and
  .services.package.labels["org.example.outputs"] == "dist/service-1.0.0.tar.gz"
' >/dev/null

printf 'pass\n'
