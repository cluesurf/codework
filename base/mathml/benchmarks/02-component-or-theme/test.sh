#!/bin/sh
set -eu

code_path="${1:-$(dirname "$0")/code.mml}"

xmllint --noout "$code_path"
case_count="$(xmllint --xpath "count(//*[local-name()='mtable' and @columnalign='left left']/*[local-name()='mtr'])" "$code_path")"
test "$case_count" -eq 3

fraction_count="$(xmllint --xpath "count(//*[local-name()='mfrac'])" "$code_path")"
test "$fraction_count" -eq 1

grep -q '<mtext>empty</mtext>' "$code_path"
grep -q '<mtext>pass</mtext>' "$code_path"
grep -q '<mtext>fail</mtext>' "$code_path"

printf 'pass\n'
