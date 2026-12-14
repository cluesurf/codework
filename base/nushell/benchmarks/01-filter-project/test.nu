use code.nu *

let records = [
  [language benchmark status median_microseconds];
  ["rust" "02-prime-sieve" "pass" 12400]
  ["c" "02-prime-sieve" "pass" 9800]
  ["go" "02-prime-sieve" "pass" 24100]
  ["python" "02-prime-sieve" "pass" 84200]
  ["zig" "02-prime-sieve" "pass" 50000]
  ["ruby" "02-prime-sieve" "fail" 15000]
  ["term" "02-prime-sieve" "pass" 18900]
]

$records
| filter-fast-passes
| each {|row| $"($row.language)\t($row.benchmark)\t($row.median_microseconds)" }
| str join "\n"
| print
