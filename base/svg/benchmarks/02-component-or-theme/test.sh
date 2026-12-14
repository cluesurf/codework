#!/bin/sh
set -eu

code_path="${1:-$(dirname "$0")/code.svg}"

xmllint --noout "$code_path"
use_count="$(xmllint --xpath "count(//*[local-name()='use' and @href='#status-badge-shape'])" "$code_path")"
test "$use_count" -eq 3

grep -q 'prefers-color-scheme: dark' "$code_path"
grep -q 'max-width: 520px' "$code_path"
grep -q 'id="populated-state"' "$code_path"
grep -q 'id="empty-state"' "$code_path"

printf 'pass\n'
