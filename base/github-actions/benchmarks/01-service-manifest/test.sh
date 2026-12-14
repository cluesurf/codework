#!/bin/sh
set -eu

CODE_FILE="${1:-$(dirname "$0")/code.yaml}"

if command -v actionlint >/dev/null 2>&1; then
  actionlint "$CODE_FILE"
fi

yq -e '
  .on.workflow_call.inputs.environment.default == "dev" and
  .on.workflow_call.inputs.port.default == 8080 and
  .on.workflow_call.inputs.healthcheck_path.default == "/healthz" and
  .jobs["resolve-dev"].env.REPLICAS == "1" and
  .jobs["resolve-dev"].env.MEMORY_LIMIT_MB == "512" and
  .jobs["resolve-dev"].env.HEALTHCHECK_INTERVAL == "15" and
  .jobs["resolve-prod"].env.REPLICAS == "3" and
  .jobs["resolve-prod"].env.MEMORY_LIMIT_MB == "2048" and
  .jobs["resolve-prod"].env.HEALTHCHECK_INTERVAL == "5" and
  .jobs["resolve-prod"].env.HEALTHCHECK_RETRIES == "5"
' "$CODE_FILE" >/dev/null

printf 'pass\n'
