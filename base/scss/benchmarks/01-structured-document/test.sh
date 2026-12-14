#!/bin/sh
set -eu

code_path="${1:-$(dirname "$0")/code.scss}"
build_directory="${2:-$(mktemp -d)}"

mkdir -p "$build_directory"
sass --no-source-map "$code_path" "$build_directory/output.css"

grep -q 'font-variant-numeric: tabular-nums' "$build_directory/output.css"
grep -q 'text-align: right' "$build_directory/output.css"
grep -q 'benchmark-code' "$build_directory/output.css"
grep -q 'benchmark-math' "$build_directory/output.css"
grep -q 'Bounds: 2' "$build_directory/output.css"

printf 'pass\n'
