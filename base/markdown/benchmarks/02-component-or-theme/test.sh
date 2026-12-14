#!/bin/sh
set -eu

code_path="${1:-$(dirname "$0")/code.md}"
rendered_html="$(cmark-gfm -e table "$code_path")"

printf '%s\n' "$rendered_html" | grep -q '<table>'
printf '%s\n' "$rendered_html" | grep -q '<code>--surface-background</code>'
printf '%s\n' "$rendered_html" | grep -q '<h2>Populated State</h2>'
printf '%s\n' "$rendered_html" | grep -q '<h2>Empty State</h2>'
printf '%s\n' "$rendered_html" | grep -q 'href="#status-pass"'
printf '%s\n' "$rendered_html" | grep -q 'href="#status-fail"'
printf '%s\n' "$rendered_html" | grep -q 'href="#status-empty"'

printf 'pass\n'
