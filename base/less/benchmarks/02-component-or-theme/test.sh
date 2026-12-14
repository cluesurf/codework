#!/bin/sh
set -eu

code_path="${1:-$(dirname "$0")/code.less}"
build_directory="${2:-$(mktemp -d)}"

mkdir -p "$build_directory"
lessc "$code_path" "$build_directory/output.css"

grep -q -- '--surface-background: #ffffff' "$build_directory/output.css"
grep -q -- '--surface-background: #09090b' "$build_directory/output.css"
grep -q 'prefers-color-scheme: dark' "$build_directory/output.css"
grep -q 'min-width: 48rem' "$build_directory/output.css"
grep -q 'data-status="pass"' "$build_directory/output.css"
grep -q 'data-status="fail"' "$build_directory/output.css"
grep -q 'data-status="empty"' "$build_directory/output.css"

printf 'pass\n'
