#!/bin/sh
set -eu

code_file="$1"
fixture_file="${TMPDIR:-/tmp}/codework-sparql-02-$$.ttl"

cat <<'EOF' > "$fixture_file"
@prefix bench: <https://code.surf/ontology/benchmark#> .

bench:r1 a bench:BenchmarkResult ; bench:language "rust" ; bench:benchmark "02-prime-sieve" ; bench:status "pass" ; bench:medianMicroseconds 10000 .
bench:r2 a bench:BenchmarkResult ; bench:language "rust" ; bench:benchmark "04-word-frequency" ; bench:status "pass" ; bench:medianMicroseconds 20000 .
bench:r3 a bench:BenchmarkResult ; bench:language "rust" ; bench:benchmark "05-matrix-multiplication" ; bench:status "pass" ; bench:medianMicroseconds 30000 .
bench:r4 a bench:BenchmarkResult ; bench:language "c" ; bench:benchmark "02-prime-sieve" ; bench:status "pass" ; bench:medianMicroseconds 8000 .
bench:r5 a bench:BenchmarkResult ; bench:language "c" ; bench:benchmark "04-word-frequency" ; bench:status "pass" ; bench:medianMicroseconds 16000 .
bench:r6 a bench:BenchmarkResult ; bench:language "go" ; bench:benchmark "02-prime-sieve" ; bench:status "pass" ; bench:medianMicroseconds 15000 .
bench:r7 a bench:BenchmarkResult ; bench:language "go" ; bench:benchmark "04-word-frequency" ; bench:status "pass" ; bench:medianMicroseconds 25000 .
bench:r8 a bench:BenchmarkResult ; bench:language "go" ; bench:benchmark "05-matrix-multiplication" ; bench:status "fail" ; bench:medianMicroseconds 5000 .
bench:r9 a bench:BenchmarkResult ; bench:language "python" ; bench:benchmark "02-prime-sieve" ; bench:status "pass" ; bench:medianMicroseconds 60000 .
bench:r10 a bench:BenchmarkResult ; bench:language "python" ; bench:benchmark "04-word-frequency" ; bench:status "pass" ; bench:medianMicroseconds 90000 .
bench:r11 a bench:BenchmarkResult ; bench:language "python" ; bench:benchmark "05-matrix-multiplication" ; bench:status "pass" ; bench:medianMicroseconds 120000 .
EOF

arq --data="$fixture_file" --query="$code_file" --results=TSV
