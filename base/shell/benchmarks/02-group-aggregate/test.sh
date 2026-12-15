#!/bin/sh
set -eu

benchmark_directory="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
. "$benchmark_directory/code.sh"

printf '%s\n' \
  'rust	02-prime-sieve	pass	10000' \
  'rust	04-word-frequency	pass	20000' \
  'rust	05-matrix-multiplication	pass	30000' \
  'c	02-prime-sieve	pass	8000' \
  'c	04-word-frequency	pass	16000' \
  'go	02-prime-sieve	pass	15000' \
  'go	04-word-frequency	pass	25000' \
  'go	05-matrix-multiplication	fail	5000' \
  'python	02-prime-sieve	pass	60000' \
  'python	04-word-frequency	pass	90000' \
  'python	05-matrix-multiplication	pass	120000' | group_passing_by_language
