#!/bin/sh
set -eu

code_path="${1:-$(dirname "$0")/code.md}"
rendered_html="$(cmark-gfm -e table "$code_path")"

printf '%s\n' "$rendered_html" | grep -q '<h1>Prime Sieve Summary</h1>'
printf '%s\n' "$rendered_html" | grep -q '&lt;'
printf '%s\n' "$rendered_html" | grep -q '&gt;'
printf '%s\n' "$rendered_html" | grep -q '&amp;'
printf '%s\n' "$rendered_html" | grep -q '<table>'
printf '%s\n' "$rendered_html" | grep -q 'align="right"'
printf '%s\n' "$rendered_html" | grep -q '<code class="language-rust">'
printf '%s\n' "$rendered_html" | grep -q '<code class="language-math">'

printf 'pass\n'
