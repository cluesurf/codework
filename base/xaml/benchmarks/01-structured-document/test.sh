#!/bin/sh
set -eu

code_path="${1:-$(dirname "$0")/code.xaml}"

xmllint --noout "$code_path"
right_aligned="$(xmllint --xpath "count(//*[local-name()='TextBlock' and @HorizontalAlignment='Right'])" "$code_path")"
test "$right_aligned" -ge 8

grep -q 'Bounds: 2 &lt;= n &lt; 1000000 &amp; limit &gt; 1' "$code_path"
grep -q 'prime \* prime &lt;= limit &amp;&amp; limit &gt; 1' "$code_path"
grep -q 'T(n) = O(n log log n)' "$code_path"

printf 'pass\n'
