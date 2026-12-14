#!/bin/sh
set -eu

code_file="$1"

{
  cat <<'EOF'
MATCH (existing:BenchmarkResult) DETACH DELETE existing;
CREATE
  (:BenchmarkResult {language: 'rust', benchmark: '02-prime-sieve', status: 'pass', median_microseconds: 12400}),
  (:BenchmarkResult {language: 'c', benchmark: '02-prime-sieve', status: 'pass', median_microseconds: 9800}),
  (:BenchmarkResult {language: 'go', benchmark: '02-prime-sieve', status: 'pass', median_microseconds: 24100}),
  (:BenchmarkResult {language: 'python', benchmark: '02-prime-sieve', status: 'pass', median_microseconds: 84200}),
  (:BenchmarkResult {language: 'zig', benchmark: '02-prime-sieve', status: 'pass', median_microseconds: 50000}),
  (:BenchmarkResult {language: 'ruby', benchmark: '02-prime-sieve', status: 'fail', median_microseconds: 15000}),
  (:BenchmarkResult {language: 'term', benchmark: '02-prime-sieve', status: 'pass', median_microseconds: 18900});
EOF
  cat "$code_file"
} | cypher-shell --format plain
