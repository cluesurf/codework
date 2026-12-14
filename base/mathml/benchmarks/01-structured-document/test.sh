#!/bin/sh
set -eu

code_path="${1:-$(dirname "$0")/code.mml}"

xmllint --noout "$code_path"
namespace_uri="$(xmllint --xpath "namespace-uri(/*)" "$code_path")"
test "$namespace_uri" = "http://www.w3.org/1998/Math/MathML"

row_count="$(xmllint --xpath "count(//*[local-name()='mtable' and @columnalign='left right right left']/*[local-name()='mtr'])" "$code_path")"
test "$row_count" -eq 4

grep -q '<mo>&lt;=</mo>' "$code_path"
grep -q '<mo>&gt;</mo>' "$code_path"
grep -q '<mo>&amp;</mo>' "$code_path"

printf 'pass\n'
