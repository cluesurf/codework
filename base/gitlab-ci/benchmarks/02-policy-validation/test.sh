#!/bin/sh
set -eu

CODE_FILE="${1:-$(dirname "$0")/code.yaml}"

yq -e '
  .stages == ["validate"] and
  .validate_policy.extends == ".policy_rules" and
  (.validate_policy.rules | length) == 1
' "$CODE_FILE" >/dev/null

JOB_SCRIPT="$(yq -r '.validate_policy.script[0]' "$CODE_FILE")"

run_case() {
  APP_ENV="$1" \
  APP_PORT="$2" \
  APP_REPLICAS="$3" \
  RUN_AS_NON_ROOT="$4" \
  RUN_AS_USER="$5" \
  IMAGE_TAG="$6" \
  sh -c "$JOB_SCRIPT" >/dev/null 2>&1
}

run_case "dev" 8080 1 "true" 10001 "v1.4.2"
run_case "prod" 8443 3 "true" 10001 "v1.4.2"

! run_case "prod" 0 3 "true" 10001 "v1.4.2"
! run_case "prod" 70000 3 "true" 10001 "v1.4.2"
! run_case "prod" 8080 1 "true" 10001 "v1.4.2"
! run_case "prod" 8080 3 "true" 0 "v1.4.2"
! run_case "prod" 8080 3 "false" 10001 "v1.4.2"
! run_case "prod" 8080 3 "true" 10001 ""

printf 'pass\n'
