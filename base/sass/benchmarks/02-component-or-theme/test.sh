#!/bin/sh
set -eu

code_path="${1:-$(dirname "$0")/code.sass}"
build_directory="${2:-$(mktemp -d)}"

mkdir -p "$build_directory"
sass --no-source-map "$code_path" "$build_directory/output.css"

grep -q -- '--surface-background: #ffffff' "$build_directory/output.css"
grep -q -- '--surface-background: #09090b' "$build_directory/output.css"
grep -q 'prefers-color-scheme: dark' "$build_directory/output.css"
grep -q 'min-width: 48rem' "$build_directory/output.css"
grep -q 'status-badge\[data-status=pass\]\|status-badge\[data-status="pass"\]' "$build_directory/output.css"
grep -q 'status-badge\[data-status=fail\]\|status-badge\[data-status="fail"\]' "$build_directory/output.css"
grep -q 'status-badge\[data-status=empty\]\|status-badge\[data-status="empty"\]' "$build_directory/output.css"

printf 'pass\n'
