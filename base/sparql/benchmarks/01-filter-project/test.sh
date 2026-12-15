#!/bin/sh
set -eu

code_file="$1"
fixture_file="${TMPDIR:-/tmp}/codework-sparql-01-$$.ttl"

printf '%s\n' '@prefix bench: <https://code.surf/ontology/benchmark#> .
@prefix xsd: <http://www.w3.org/2001/XMLSchema#> .

bench:r1 a bench:BenchmarkResult ; bench:language "rust" ; bench:benchmark "02-prime-sieve" ; bench:status "pass" ; bench:medianMicroseconds 12400 .
bench:r2 a bench:BenchmarkResult ; bench:language "c" ; bench:benchmark "02-prime-sieve" ; bench:status "pass" ; bench:medianMicroseconds 9800 .
bench:r3 a bench:BenchmarkResult ; bench:language "go" ; bench:benchmark "02-prime-sieve" ; bench:status "pass" ; bench:medianMicroseconds 24100 .
bench:r4 a bench:BenchmarkResult ; bench:language "python" ; bench:benchmark "02-prime-sieve" ; bench:status "pass" ; bench:medianMicroseconds 84200 .
bench:r5 a bench:BenchmarkResult ; bench:language "zig" ; bench:benchmark "02-prime-sieve" ; bench:status "pass" ; bench:medianMicroseconds 50000 .
bench:r6 a bench:BenchmarkResult ; bench:language "ruby" ; bench:benchmark "02-prime-sieve" ; bench:status "fail" ; bench:medianMicroseconds 15000 .
bench:r7 a bench:BenchmarkResult ; bench:language "term" ; bench:benchmark "02-prime-sieve" ; bench:status "pass" ; bench:medianMicroseconds 18900 .' > "$fixture_file"

arq --data="$fixture_file" --query="$code_file" --results=TSV
