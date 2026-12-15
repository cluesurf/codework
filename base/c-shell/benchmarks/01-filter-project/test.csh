#!/usr/bin/env tcsh
set bench_dir = `dirname "$0"`
printf '%s\n' \
  'rust	02-prime-sieve	pass	12400' \
  'c	02-prime-sieve	pass	9800' \
  'go	02-prime-sieve	pass	24100' \
  'python	02-prime-sieve	pass	84200' \
  'zig	02-prime-sieve	pass	50000' \
  'ruby	02-prime-sieve	fail	15000' \
  'term	02-prime-sieve	pass	18900' | tcsh -f "$bench_dir/code.csh"
