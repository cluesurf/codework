#!/bin/sh
set -eu

CODE_FILE="${1:-$(dirname "$0")/code.yaml}"

yq -e 'select(document_index == 0) |
  .apiVersion == "admissionregistration.k8s.io/v1" and
  .kind == "ValidatingAdmissionPolicy" and
  .spec.failurePolicy == "Fail" and
  (.spec.validations | length) == 4
' "$CODE_FILE" >/dev/null

yq -e 'select(document_index == 1) |
  .kind == "ValidatingAdmissionPolicyBinding" and
  .spec.policyName == "service-workload-invariants" and
  .spec.validationActions[0] == "Deny"
' "$CODE_FILE" >/dev/null

evaluate_deployment() {
  ENV="$1"
  PORT="$2"
  REPLICAS="$3"
  NON_ROOT="$4"
  UID_VAL="$5"
  IMAGE="$6"

  [ "$PORT" -ge 1 ] && [ "$PORT" -le 65535 ] || return 1
  if [ "$ENV" = "prod" ] && [ "$REPLICAS" -lt 2 ]; then return 1; fi
  [ "$NON_ROOT" = "true" ] && [ "$UID_VAL" -gt 0 ] || return 1
  case "$IMAGE" in
    *:?*) ;;
    *) return 1 ;;
  esac
  return 0
}

evaluate_deployment "dev" 8080 1 "true" 10001 "ghcr.io/example/web-api:v1.4.2"
evaluate_deployment "prod" 8443 3 "true" 10001 "ghcr.io/example/web-api:v1.4.2"

! evaluate_deployment "prod" 0 3 "true" 10001 "ghcr.io/example/web-api:v1.4.2"
! evaluate_deployment "prod" 70000 3 "true" 10001 "ghcr.io/example/web-api:v1.4.2"
! evaluate_deployment "prod" 8080 1 "true" 10001 "ghcr.io/example/web-api:v1.4.2"
! evaluate_deployment "prod" 8080 3 "true" 0 "ghcr.io/example/web-api:v1.4.2"
! evaluate_deployment "prod" 8080 3 "false" 10001 "ghcr.io/example/web-api:v1.4.2"
! evaluate_deployment "prod" 8080 3 "true" 10001 "ghcr.io/example/web-api:"

printf 'pass\n'
