#!/bin/sh
set -eu

code_path="${1:-$(dirname "$0")/code.tex}"
build_directory="${2:-$(mktemp -d)}"

mkdir -p "$build_directory"
pdflatex -interaction=nonstopmode -halt-on-error -output-directory="$build_directory" "$code_path" >/dev/null
test -s "$build_directory/code.pdf"

printf 'pass\n'
