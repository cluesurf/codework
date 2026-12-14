#!/bin/sh
set -eu

CODE_FILE="${1:-$(dirname "$0")/code.yaml}"

yq -e '
  .stages == ["compile", "test", "package"] and
  (.compile.needs // [] | length) == 0 and
  .compile.artifacts.paths == ["build/app.bin"] and
  .test.stage == "test" and
  .test.needs[0].job == "compile" and
  .test.needs[0].artifacts == true and
  .test.artifacts.paths == ["build/test-report.json"] and
  .package.stage == "package" and
  ([.package.needs[].job] == ["compile", "test"]) and
  .package.artifacts.paths == ["dist/service-1.0.0.tar.gz"]
' "$CODE_FILE" >/dev/null

printf 'pass\n'
