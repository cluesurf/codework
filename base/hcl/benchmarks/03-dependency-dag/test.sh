#!/bin/sh
set -eu

CODE_FILE="${1:-$(dirname "$0")/code.hcl}"
PARSED="$(hcl2json "$CODE_FILE")"

printf '%s\n' "$PARSED" | jq -e '
  .pipeline.service_release[0] as $pipe |
  $pipe.stage.compile[0] as $c |
  $pipe.stage.test[0] as $t |
  $pipe.stage.package[0] as $p |
  ($pipe.order == ["compile", "test", "package"]) and
  ($c.depends_on == []) and
  ($c.outputs == ["build/app.bin"]) and
  ($t.depends_on == ["compile"]) and
  ($t.inputs | index("build/app.bin") != null) and
  ($t.outputs == ["build/test-report.json"]) and
  ($p.depends_on == ["compile", "test"]) and
  ($p.inputs | index("build/app.bin") != null) and
  ($p.inputs | index("build/test-report.json") != null) and
  ($p.outputs == ["dist/service-1.0.0.tar.gz"])
' >/dev/null

printf 'pass\n'
