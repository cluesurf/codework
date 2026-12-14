#!/bin/sh
set -eu

CODE_FILE="${1:-$(dirname "$0")/code.dockerfile}"

grep -q '^FROM .* AS policy-check$' "$CODE_FILE"
grep -q '^USER \${APP_USER_UID}:\${APP_USER_UID}$' "$CODE_FILE"
grep -q '^FROM \${IMAGE_REPO}:\${IMAGE_TAG} AS runtime$' "$CODE_FILE"

check_policy() {
  IMAGE_TAG="$1"
  APP_ENV="$2"
  APP_PORT="$3"
  APP_REPLICAS="$4"
  APP_USER_UID="$5"

  [ -n "$IMAGE_TAG" ] || return 1
  case "$APP_PORT" in ''|*[!0-9]*) return 1 ;; esac
  [ "$APP_PORT" -ge 1 ] && [ "$APP_PORT" -le 65535 ] || return 1
  case "$APP_REPLICAS" in ''|*[!0-9]*) return 1 ;; esac
  [ "$APP_REPLICAS" -ge 1 ] || return 1
  if [ "$APP_ENV" = "prod" ] && [ "$APP_REPLICAS" -lt 2 ]; then return 1; fi
  case "$APP_USER_UID" in ''|*[!0-9]*) return 1 ;; esac
  [ "$APP_USER_UID" -gt 0 ] || return 1
  return 0
}

check_policy "v1.4.2" "dev" 8080 1 10001
check_policy "v1.4.2" "prod" 8443 3 10001

! check_policy "v1.4.2" "prod" 0 3 10001
! check_policy "v1.4.2" "prod" 70000 3 10001
! check_policy "v1.4.2" "prod" 8080 1 10001
! check_policy "v1.4.2" "prod" 8080 3 0
! check_policy "" "prod" 8080 3 10001

printf 'pass\n'
