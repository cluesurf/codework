#!/bin/sh
set -eu

CODE_FILE="${1:-$(dirname "$0")/code.yaml}"

if command -v actionlint >/dev/null 2>&1; then
  actionlint "$CODE_FILE"
fi

yq -e '
  (.jobs.compile.needs // [] | length) == 0 and
  .jobs.compile.steps[2].with.path == "build/app.bin" and
  .jobs.test.needs == ["compile"] and
  .jobs.test.steps[3].with.path == "build/test-report.json" and
  .jobs.package.needs == ["compile", "test"] and
  .jobs.package.steps[3].with.path == "dist/service-1.0.0.tar.gz"
' "$CODE_FILE" >/dev/null

printf 'pass\n'
