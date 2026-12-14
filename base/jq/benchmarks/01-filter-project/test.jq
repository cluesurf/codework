include "code";

[
  {"language": "rust", "benchmark": "02-prime-sieve", "status": "pass", "median_microseconds": 12400},
  {"language": "c", "benchmark": "02-prime-sieve", "status": "pass", "median_microseconds": 9800},
  {"language": "go", "benchmark": "02-prime-sieve", "status": "pass", "median_microseconds": 24100},
  {"language": "python", "benchmark": "02-prime-sieve", "status": "pass", "median_microseconds": 84200},
  {"language": "zig", "benchmark": "02-prime-sieve", "status": "pass", "median_microseconds": 50000},
  {"language": "ruby", "benchmark": "02-prime-sieve", "status": "fail", "median_microseconds": 15000},
  {"language": "term", "benchmark": "02-prime-sieve", "status": "pass", "median_microseconds": 18900}
]
| filter_fast_passes
| .[]
| "\(.language)\t\(.benchmark)\t\(.median_microseconds)"
