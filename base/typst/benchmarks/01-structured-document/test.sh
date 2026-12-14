#!/bin/sh
set -eu

code_path="${1:-$(dirname "$0")/code.typ}"
build_directory="${2:-$(mktemp -d)}"

mkdir -p "$build_directory"
typst compile "$code_path" "$build_directory/output.pdf"
test -s "$build_directory/output.pdf"

printf 'pass\n'
