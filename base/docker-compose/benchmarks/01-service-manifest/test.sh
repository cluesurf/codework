#!/bin/sh
set -eu

CODE_FILE="${1:-$(dirname "$0")/code.yaml}"

DEFAULT_JSON="$(docker compose -f "$CODE_FILE" --profile dev --profile prod config --format json)"
printf '%s\n' "$DEFAULT_JSON" | jq -e '
  .services["web-dev"].deploy.replicas == 1 and
  .services["web-dev"].deploy.resources.limits.memory == "536870912" and
  .services["web-dev"].environment.APP_PORT == "8080" and
  .services["web-dev"].environment.HEALTHCHECK_PATH == "/healthz" and
  .services["web-prod"].deploy.replicas == 3 and
  .services["web-prod"].deploy.resources.limits.memory == "2147483648" and
  .services["web-prod"].healthcheck.retries == 5
' >/dev/null

OVERRIDE_JSON="$(
  APP_PORT=9090 \
  PROD_REPLICAS=5 \
  PROD_MEMORY_LIMIT=4096M \
  HEALTHCHECK_PATH=/readyz \
  docker compose -f "$CODE_FILE" --profile prod config --format json
)"
printf '%s\n' "$OVERRIDE_JSON" | jq -e '
  .services["web-prod"].deploy.replicas == 5 and
  .services["web-prod"].deploy.resources.limits.memory == "4294967296" and
  .services["web-prod"].environment.APP_PORT == "9090" and
  .services["web-prod"].environment.HEALTHCHECK_PATH == "/readyz"
' >/dev/null

printf 'pass\n'
