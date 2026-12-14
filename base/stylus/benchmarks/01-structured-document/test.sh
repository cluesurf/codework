#!/bin/sh
set -eu

code_path="${1:-$(dirname "$0")/code.styl}"
build_directory="${2:-$(mktemp -d)}"

mkdir -p "$build_directory"
stylus "$code_path" --out "$build_directory" >/dev/null
output_css="$build_directory/$(basename "$code_path" .styl).css"

grep -q 'font-variant-numeric: tabular-nums' "$output_css"
grep -q 'text-align: right' "$output_css"
grep -q 'benchmark-code' "$output_css"
grep -q 'benchmark-math' "$output_css"
grep -q 'Bounds: 2' "$output_css"

printf 'pass\n'
