#!/bin/sh
set -eu

code_file="$1"

{
  cat <<'EOF'
MATCH (existing:BenchmarkResult) DETACH DELETE existing;
CREATE
  (:BenchmarkResult {language: 'rust', benchmark: '02-prime-sieve', status: 'pass', median_microseconds: 10000}),
  (:BenchmarkResult {language: 'rust', benchmark: '04-word-frequency', status: 'pass', median_microseconds: 20000}),
  (:BenchmarkResult {language: 'rust', benchmark: '05-matrix-multiplication', status: 'pass', median_microseconds: 30000}),
  (:BenchmarkResult {language: 'c', benchmark: '02-prime-sieve', status: 'pass', median_microseconds: 8000}),
  (:BenchmarkResult {language: 'c', benchmark: '04-word-frequency', status: 'pass', median_microseconds: 16000}),
  (:BenchmarkResult {language: 'go', benchmark: '02-prime-sieve', status: 'pass', median_microseconds: 15000}),
  (:BenchmarkResult {language: 'go', benchmark: '04-word-frequency', status: 'pass', median_microseconds: 25000}),
  (:BenchmarkResult {language: 'go', benchmark: '05-matrix-multiplication', status: 'fail', median_microseconds: 5000}),
  (:BenchmarkResult {language: 'python', benchmark: '02-prime-sieve', status: 'pass', median_microseconds: 60000}),
  (:BenchmarkResult {language: 'python', benchmark: '04-word-frequency', status: 'pass', median_microseconds: 90000}),
  (:BenchmarkResult {language: 'python', benchmark: '05-matrix-multiplication', status: 'pass', median_microseconds: 120000});
EOF
  cat "$code_file"
} | cypher-shell --format plain
