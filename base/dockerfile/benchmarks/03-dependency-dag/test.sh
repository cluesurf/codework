#!/bin/sh
set -eu

CODE_FILE="${1:-$(dirname "$0")/code.dockerfile}"

STAGES="$(awk '/^FROM .* AS / { print $4 }' "$CODE_FILE" | tr '\n' ' ' | sed 's/ $//')"
[ "$STAGES" = "compile test package artifact" ]

grep -q 'COPY --from=compile /workspace/build/app.bin ./build/app.bin' "$CODE_FILE"
grep -q 'COPY --from=test /workspace/build/test-report.json ./build/test-report.json' "$CODE_FILE"
grep -q 'COPY --from=package /workspace/dist/service-1.0.0.tar.gz /dist/service-1.0.0.tar.gz' "$CODE_FILE"

printf 'pass\n'
