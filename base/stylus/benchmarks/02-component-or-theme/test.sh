#!/bin/sh
set -eu

code_path="${1:-$(dirname "$0")/code.styl}"
build_directory="${2:-$(mktemp -d)}"

mkdir -p "$build_directory"
stylus "$code_path" --out "$build_directory" >/dev/null
output_css="$build_directory/$(basename "$code_path" .styl).css"

grep -q -- '--surface-background: #ffffff' "$output_css"
grep -q -- '--surface-background: #09090b' "$output_css"
grep -q 'prefers-color-scheme: dark' "$output_css"
grep -q 'min-width: 48rem' "$output_css"
grep -q 'data-status="pass"' "$output_css"
grep -q 'data-status="fail"' "$output_css"
grep -q 'data-status="empty"' "$output_css"

printf 'pass\n'
