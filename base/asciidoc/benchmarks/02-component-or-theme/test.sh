#!/bin/sh
set -eu

code_path="${1:-$(dirname "$0")/code.adoc}"
build_directory="${2:-$(mktemp -d)}"

mkdir -p "$build_directory"
asciidoctor -s -a theme=light -o "$build_directory/empty.html" "$code_path"
asciidoctor -s -a theme=dark -a populated -o "$build_directory/populated.html" "$code_path"

grep -q '#ffffff' "$build_directory/empty.html"
grep -q 'No benchmark runs recorded' "$build_directory/empty.html"
grep -q 'status-badge empty' "$build_directory/empty.html"

grep -q '#09090b' "$build_directory/populated.html"
grep -q 'Rust (3,369 us)' "$build_directory/populated.html"
grep -q 'status-badge pass' "$build_directory/populated.html"
grep -q 'status-badge fail' "$build_directory/populated.html"

printf 'pass\n'
