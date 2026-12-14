#!/bin/sh
set -eu

CODE_FILE="${1:-$(dirname "$0")/code.hcl}"
PARSED="$(hcl2json "$CODE_FILE")"

printf '%s\n' "$PARSED" | jq -e '
  .defaults[0] as $d |
  .environment.dev[0] as $dev |
  .environment.prod[0] as $prod |
  .override.prod_canary[0] as $ov |
  ($d.name == "web-api") and
  ($d.port == 8080) and
  ($d.healthcheck[0].path == "/healthz") and
  (($dev.replicas // $d.replicas) == 1) and
  (($dev.memory_limit_mb // $d.memory_limit_mb) == 512) and
  (($prod.replicas // $d.replicas) == 3) and
  (($prod.memory_limit_mb // $d.memory_limit_mb) == 2048) and
  (($prod.healthcheck[0].interval_seconds // $d.healthcheck[0].interval_seconds) == 5) and
  (($ov.replicas // $prod.replicas) == 5) and
  (($ov.port // $d.port) == 9090) and
  (($ov.memory_limit_mb // $prod.memory_limit_mb) == 4096) and
  (($ov.healthcheck[0].path // $d.healthcheck[0].path) == "/readyz")
' >/dev/null

printf 'pass\n'
