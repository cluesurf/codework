#!/bin/sh
set -eu

code_file="$1"
script_file="${TMPDIR:-/tmp}/codework-kql-01-$$.kql"

{
  cat <<'EOF'
let BenchmarkResults = datatable(
  language: string,
  benchmark: string,
  status: string,
  median_microseconds: long
) [
  "rust", "02-prime-sieve", "pass", 12400,
  "c", "02-prime-sieve", "pass", 9800,
  "go", "02-prime-sieve", "pass", 24100,
  "python", "02-prime-sieve", "pass", 84200,
  "zig", "02-prime-sieve", "pass", 50000,
  "ruby", "02-prime-sieve", "fail", 15000,
  "term", "02-prime-sieve", "pass", 18900
];
EOF
  cat "$code_file"
} > "$script_file"

kusto-cli -script:"$script_file"
