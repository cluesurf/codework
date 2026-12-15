#!/bin/sh
set -eu

code_file="$1"
expression="$(cat "$code_file")"

printf '%s\n' '<suite>
  <record language="rust" benchmark="02-prime-sieve" status="pass"><median_microseconds>10000</median_microseconds></record>
  <record language="rust" benchmark="04-word-frequency" status="pass"><median_microseconds>20000</median_microseconds></record>
  <record language="rust" benchmark="05-matrix-multiplication" status="pass"><median_microseconds>30000</median_microseconds></record>
  <record language="c" benchmark="02-prime-sieve" status="pass"><median_microseconds>8000</median_microseconds></record>
  <record language="c" benchmark="04-word-frequency" status="pass"><median_microseconds>16000</median_microseconds></record>
  <record language="go" benchmark="02-prime-sieve" status="pass"><median_microseconds>15000</median_microseconds></record>
  <record language="go" benchmark="04-word-frequency" status="pass"><median_microseconds>25000</median_microseconds></record>
  <record language="go" benchmark="05-matrix-multiplication" status="fail"><median_microseconds>5000</median_microseconds></record>
  <record language="python" benchmark="02-prime-sieve" status="pass"><median_microseconds>60000</median_microseconds></record>
  <record language="python" benchmark="04-word-frequency" status="pass"><median_microseconds>90000</median_microseconds></record>
  <record language="python" benchmark="05-matrix-multiplication" status="pass"><median_microseconds>120000</median_microseconds></record>
</suite>' | xidel --silent --xml - --xpath "$expression"
