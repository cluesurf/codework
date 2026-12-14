#!/usr/bin/env bash
set -euo pipefail

code_file="$1"
pattern="$(cat "$code_file")"
scratch_directory="$(mktemp -d "${TMPDIR:-/tmp}/codework-glob-01.XXXXXX")"

for relative_path in \
  "results/rust/02-prime-sieve/pass/012400.json" \
  "results/c/02-prime-sieve/pass/009800.json" \
  "results/go/02-prime-sieve/pass/024100.json" \
  "results/python/02-prime-sieve/pass/084200.json" \
  "results/zig/02-prime-sieve/pass/050000.json" \
  "results/ruby/02-prime-sieve/fail/015000.json" \
  "results/term/02-prime-sieve/pass/018900.json"
do
  mkdir -p "$scratch_directory/$(dirname "$relative_path")"
  : > "$scratch_directory/$relative_path"
done

(
  cd "$scratch_directory"
  shopt -s nullglob
  for matched in $pattern; do
    IFS='/' read -r _prefix language benchmark _status filename <<< "$matched"
    microseconds="$((10#${filename%.json}))"
    printf "%s\t%s\t%d\n" "$language" "$benchmark" "$microseconds"
  done
) | LC_ALL=C sort -t $'\t' -k3,3n -k1,1 -k2,2
