use code.nu *

let records = [
  [language benchmark status median_microseconds];
  ["rust" "02-prime-sieve" "pass" 10000]
  ["rust" "04-word-frequency" "pass" 20000]
  ["rust" "05-matrix-multiplication" "pass" 30000]
  ["c" "02-prime-sieve" "pass" 8000]
  ["c" "04-word-frequency" "pass" 16000]
  ["go" "02-prime-sieve" "pass" 15000]
  ["go" "04-word-frequency" "pass" 25000]
  ["go" "05-matrix-multiplication" "fail" 5000]
  ["python" "02-prime-sieve" "pass" 60000]
  ["python" "04-word-frequency" "pass" 90000]
  ["python" "05-matrix-multiplication" "pass" 120000]
]

$records
| group-passing-by-language
| each {|row| $"($row.language)\t($row.pass_count)\t($row.average_microseconds)\t($row.median_microseconds)" }
| str join "\n"
| print
