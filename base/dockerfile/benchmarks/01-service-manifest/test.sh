#!/bin/sh
set -eu

CODE_FILE="${1:-$(dirname "$0")/code.dockerfile}"

grep -q '^ARG APP_PORT=8080$' "$CODE_FILE"
grep -q '^ARG HEALTHCHECK_PATH=/healthz$' "$CODE_FILE"
grep -q '^FROM .* AS base$' "$CODE_FILE"
grep -q '^FROM base AS dev$' "$CODE_FILE"
grep -q '^ARG APP_REPLICAS=1$' "$CODE_FILE"
grep -q '^ARG APP_MEMORY_LIMIT_MB=512$' "$CODE_FILE"
grep -q '^FROM base AS prod$' "$CODE_FILE"
grep -q '^ARG APP_REPLICAS=3$' "$CODE_FILE"
grep -q '^ARG APP_MEMORY_LIMIT_MB=2048$' "$CODE_FILE"
grep -q '^HEALTHCHECK ' "$CODE_FILE"

printf 'pass\n'
