#!/bin/sh
set -eu

code_path="${1:-$(dirname "$0")/code.svg}"

xmllint --noout "$code_path"
title_text="$(xmllint --xpath "string(/*[local-name()='svg']/*[local-name()='title'])" "$code_path")"
test "$title_text" = "Prime Sieve Summary"

numeric_count="$(xmllint --xpath "count(//*[local-name()='text' and @text-anchor='end'])" "$code_path")"
test "$numeric_count" -ge 9

grep -q '2 &lt;= n &lt; 1000000 &amp; status = pass' "$code_path"
grep -q 'prime \* prime &lt;= limit &amp;&amp; limit &gt; 1' "$code_path"

printf 'pass\n'
