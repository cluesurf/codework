#!/bin/sh
set -eu

code_path="${1:-$(dirname "$0")/code.adoc}"
build_directory="${2:-$(mktemp -d)}"

mkdir -p "$build_directory"
asciidoctor -s -o "$build_directory/output.html" "$code_path"

grep -q '2 &lt;= n &lt; 1000000 &amp; limit &gt; 1' "$build_directory/output.html"
grep -q 'halign-right' "$build_directory/output.html"
grep -q '3,369' "$build_directory/output.html"
grep -q '84,210' "$build_directory/output.html"
grep -q 'language-rust' "$build_directory/output.html"
grep -q 'T(n) = O(n \\log \\log n)' "$build_directory/output.html"

printf 'pass\n'
