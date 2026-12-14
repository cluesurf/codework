#!/bin/sh
set -eu

code_path="${1:-$(dirname "$0")/code.xaml}"

xmllint --noout "$code_path"
theme_count="$(xmllint --xpath "count(//*[local-name()='ThemeDictionaries']/*[local-name()='ResourceDictionary'])" "$code_path")"
test "$theme_count" -eq 2

trigger_count="$(xmllint --xpath "count(//*[local-name()='DataTrigger'])" "$code_path")"
test "$trigger_count" -ge 4

grep -q 'No benchmark runs recorded' "$code_path"
grep -q 'StatusBadgeStyle' "$code_path"

printf 'pass\n'
