#!/bin/sh
set -eu

code_file="$1"
expression="$(cat "$code_file")"

printf '%s\n' '<suite>
  <record language="rust" benchmark="02-prime-sieve" status="pass"><median_microseconds>12400</median_microseconds></record>
  <record language="c" benchmark="02-prime-sieve" status="pass"><median_microseconds>9800</median_microseconds></record>
  <record language="go" benchmark="02-prime-sieve" status="pass"><median_microseconds>24100</median_microseconds></record>
  <record language="python" benchmark="02-prime-sieve" status="pass"><median_microseconds>84200</median_microseconds></record>
  <record language="zig" benchmark="02-prime-sieve" status="pass"><median_microseconds>50000</median_microseconds></record>
  <record language="ruby" benchmark="02-prime-sieve" status="fail"><median_microseconds>15000</median_microseconds></record>
  <record language="term" benchmark="02-prime-sieve" status="pass"><median_microseconds>18900</median_microseconds></record>
</suite>' | xidel --silent --xml - --xpath "$expression"
