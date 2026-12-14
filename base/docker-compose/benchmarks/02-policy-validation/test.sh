#!/bin/sh
set -eu

CODE_FILE="${1:-$(dirname "$0")/code.yaml}"

validate_case() {
  RENDERED="$(
    APP_ENV="$1" \
    APP_PORT="$2" \
    APP_REPLICAS="$3" \
    APP_USER_UID="$4" \
    IMAGE_TAG="$5" \
    docker compose -f "$CODE_FILE" config --format json 2>/dev/null
  )" || return 1

  printf '%s\n' "$RENDERED" | jq -e '
    .services.web as $w |
    ($w.environment.APP_PORT | tonumber) as $port |
    ($w.deploy.replicas | tonumber) as $replicas |
    ($w.user | split(":")[0] | tonumber) as $uid |
    ($w.image | split(":")[1] // "") as $tag |
    ($port >= 1 and $port <= 65535) and
    ($replicas >= 1 and ($w.environment.APP_ENV != "prod" or $replicas >= 2)) and
    ($uid > 0) and
    (($tag | length) > 0)
  ' >/dev/null
}

validate_case "dev" 8080 1 10001 "v1.4.2"
validate_case "prod" 8443 3 10001 "v1.4.2"

! validate_case "prod" 0 3 10001 "v1.4.2"
! validate_case "prod" 70000 3 10001 "v1.4.2"
! validate_case "prod" 8080 1 10001 "v1.4.2"
! validate_case "prod" 8080 3 0 "v1.4.2"
! validate_case "prod" 8080 3 10001 ""

printf 'pass\n'
