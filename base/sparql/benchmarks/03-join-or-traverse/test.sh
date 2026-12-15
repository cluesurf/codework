#!/bin/sh
set -eu

code_file="$1"
fixture_file="${TMPDIR:-/tmp}/codework-sparql-03-$$.ttl"

printf '%s\n' '@prefix bench: <https://code.surf/ontology/benchmark#> .

bench:mArm64 a bench:Machine ; bench:host "host-arm64" ; bench:architecture "aarch64" ; bench:cpuCount 12 ; bench:operatingSystem "macos" .
bench:mX64 a bench:Machine ; bench:host "host-x64" ; bench:architecture "x86_64" ; bench:cpuCount 16 ; bench:operatingSystem "linux" .

bench:term a bench:Language ; bench:name "term" ; bench:ranOn bench:mArm64 ; bench:dependsOn bench:rust, bench:typescript .
bench:rust a bench:Language ; bench:name "rust" ; bench:ranOn bench:mArm64 ; bench:dependsOn bench:llvm .
bench:typescript a bench:Language ; bench:name "typescript" ; bench:dependsOn bench:node .
bench:llvm a bench:Language ; bench:name "llvm" ; bench:dependsOn bench:libc .
bench:node a bench:Language ; bench:name "node" ; bench:dependsOn bench:libc .
bench:c a bench:Language ; bench:name "c" ; bench:ranOn bench:mArm64 ; bench:dependsOn bench:libc .
bench:libc a bench:Language ; bench:name "libc" .
bench:go a bench:Language ; bench:name "go" ; bench:ranOn bench:mX64 .' > "$fixture_file"

arq --data="$fixture_file" --query="$code_file" --results=TSV
