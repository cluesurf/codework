#!/bin/sh
set -eu

code_file="$1"

rg -N -o -r '$language	$median_microseconds' -f "$code_file" <<'EOF' | LC_ALL=C sort -t '	' -k1,1 -k2,2n | awk -F '\t' '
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
' | LC_ALL=C sort -t '	' -k3,3n -k1,1
language=rust	benchmark=02-prime-sieve	status=pass	median_microseconds=10000
language=rust	benchmark=04-word-frequency	status=pass	median_microseconds=20000
language=rust	benchmark=05-matrix-multiplication	status=pass	median_microseconds=30000
language=c	benchmark=02-prime-sieve	status=pass	median_microseconds=8000
language=c	benchmark=04-word-frequency	status=pass	median_microseconds=16000
language=go	benchmark=02-prime-sieve	status=pass	median_microseconds=15000
language=go	benchmark=04-word-frequency	status=pass	median_microseconds=25000
language=go	benchmark=05-matrix-multiplication	status=fail	median_microseconds=5000
language=python	benchmark=02-prime-sieve	status=pass	median_microseconds=60000
language=python	benchmark=04-word-frequency	status=pass	median_microseconds=90000
language=python	benchmark=05-matrix-multiplication	status=pass	median_microseconds=120000
EOF
