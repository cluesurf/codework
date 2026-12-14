#!/usr/bin/env bash
set -euo pipefail

code_file="$1"
pattern="$(cat "$code_file")"
scratch_directory="$(mktemp -d "${TMPDIR:-/tmp}/codework-glob-02.XXXXXX")"

for relative_path in \
  "results/rust/02-prime-sieve/pass/010000.json" \
  "results/rust/04-word-frequency/pass/020000.json" \
  "results/rust/05-matrix-multiplication/pass/030000.json" \
  "results/c/02-prime-sieve/pass/008000.json" \
  "results/c/04-word-frequency/pass/016000.json" \
  "results/go/02-prime-sieve/pass/015000.json" \
  "results/go/04-word-frequency/pass/025000.json" \
  "results/go/05-matrix-multiplication/fail/005000.json" \
  "results/python/02-prime-sieve/pass/060000.json" \
  "results/python/04-word-frequency/pass/090000.json" \
  "results/python/05-matrix-multiplication/pass/120000.json"
do
  mkdir -p "$scratch_directory/$(dirname "$relative_path")"
  : > "$scratch_directory/$relative_path"
done

(
  cd "$scratch_directory"
  shopt -s nullglob
  for matched in $pattern; do
    IFS='/' read -r _prefix language _benchmark _status filename <<< "$matched"
    microseconds="$((10#${filename%.json}))"
    printf "%s\t%d\n" "$language" "$microseconds"
  done
) | LC_ALL=C sort -t $'\t' -k1,1 -k2,2n | awk -F '\t' '
function flush_group(language, count, values, sum, average, middle, median) {
  if (count == 0) return
  average = sum / count
  middle = int(count / 2)
  if (count % 2 == 1) {
    median = values[middle + 1]
  } else {
    median = (values[middle] + values[middle + 1]) / 2
  }
  printf "%s\t%d\t%.2f\t%.2f\n", language, count, average, median
}
{
  if ($1 != current_language && count > 0) {
    flush_group(current_language, count, values, sum)
    count = 0
    sum = 0
  }
  current_language = $1
  count += 1
  values[count] = $2 + 0
  sum += $2 + 0
}
END {
  flush_group(current_language, count, values, sum)
}
' | LC_ALL=C sort -t $'\t' -k3,3n -k1,1
