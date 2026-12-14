#!/bin/sh
set -eu

CODE_FILE="${1:-$(dirname "$0")/code.yaml}"

yq -e '
  .[".service_defaults"].variables.SERVICE_NAME == "web-api" and
  .[".service_defaults"].variables.APP_PORT == "8080" and
  .[".service_defaults"].variables.HEALTHCHECK_PATH == "/healthz" and
  .deploy_dev.extends == ".service_defaults" and
  .deploy_dev.variables.REPLICAS == "1" and
  .deploy_dev.variables.MEMORY_LIMIT_MB == "512" and
  .deploy_dev.variables.HEALTHCHECK_INTERVAL == "15" and
  .deploy_prod.extends == ".service_defaults" and
  .deploy_prod.variables.REPLICAS == "3" and
  .deploy_prod.variables.MEMORY_LIMIT_MB == "2048" and
  .deploy_prod.variables.HEALTHCHECK_INTERVAL == "5" and
  .deploy_prod.variables.HEALTHCHECK_RETRIES == "5" and
  .deploy_prod_canary.extends == "deploy_prod" and
  .deploy_prod_canary.variables.REPLICAS == "5" and
  .deploy_prod_canary.variables.APP_PORT == "9090" and
  .deploy_prod_canary.variables.MEMORY_LIMIT_MB == "4096" and
  .deploy_prod_canary.variables.HEALTHCHECK_PATH == "/readyz"
' "$CODE_FILE" >/dev/null

printf 'pass\n'
