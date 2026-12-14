#!/bin/sh
set -eu

CODE_FILE="${1:-$(dirname "$0")/code.hcl}"
PARSED="$(hcl2json "$CODE_FILE")"

printf '%s\n' "$PARSED" | jq -e '
  .policy.service_invariants[0] as $p |
  def check($f):
    ($f.port >= $p.min_tcp_port and $f.port <= $p.max_tcp_port) and
    ($f.replicas >= 1 and ($f.environment != "prod" or $f.replicas >= $p.min_prod_replicas)) and
    ((not $p.require_non_root) or ($f.run_as_non_root == true and $f.run_as_user > 0)) and
    ((not $p.require_image_tag) or (($f.image_tag | type) == "string" and ($f.image_tag | length) > 0));
  (.fixture | to_entries | length >= 7) and
  (.fixture | to_entries | all(check(.value[0]) == .value[0].expect_valid))
' >/dev/null

printf 'pass\n'
