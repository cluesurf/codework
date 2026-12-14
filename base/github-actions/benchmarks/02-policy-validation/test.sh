#!/bin/sh
set -eu

CODE_FILE="${1:-$(dirname "$0")/code.yaml}"

if command -v actionlint >/dev/null 2>&1; then
  actionlint "$CODE_FILE"
fi

yq -e '
  .on.workflow_call.inputs.environment.required == true and
  .on.workflow_call.inputs.port.required == true and
  .on.workflow_call.inputs.replicas.required == true and
  .on.workflow_call.inputs.run_as_non_root.required == true and
  .on.workflow_call.inputs.run_as_user.required == true and
  .on.workflow_call.inputs.image_tag.required == true
' "$CODE_FILE" >/dev/null

STEP_SCRIPT="$(yq -r '.jobs["validate-policy"].steps[0].run' "$CODE_FILE")"

run_case() {
  APP_ENV="$1" \
  APP_PORT="$2" \
  APP_REPLICAS="$3" \
  RUN_AS_NON_ROOT="$4" \
  RUN_AS_USER="$5" \
  IMAGE_TAG="$6" \
  sh -c "$STEP_SCRIPT" >/dev/null 2>&1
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
