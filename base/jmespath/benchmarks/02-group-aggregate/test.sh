#!/bin/sh
set -eu

code_file="$1"

jp -f "$code_file" <<'EOF'
{
  "languages": [
    {
      "language": "rust",
      "results": [
        {"benchmark": "02-prime-sieve", "status": "pass", "median_microseconds": 10000},
        {"benchmark": "04-word-frequency", "status": "pass", "median_microseconds": 20000},
        {"benchmark": "05-matrix-multiplication", "status": "pass", "median_microseconds": 30000}
      ]
    },
    {
      "language": "c",
      "results": [
        {"benchmark": "02-prime-sieve", "status": "pass", "median_microseconds": 8000},
        {"benchmark": "04-word-frequency", "status": "pass", "median_microseconds": 16000}
      ]
    },
    {
      "language": "go",
      "results": [
        {"benchmark": "02-prime-sieve", "status": "pass", "median_microseconds": 15000},
        {"benchmark": "04-word-frequency", "status": "pass", "median_microseconds": 25000},
        {"benchmark": "05-matrix-multiplication", "status": "fail", "median_microseconds": 5000}
      ]
    },
    {
      "language": "python",
      "results": [
        {"benchmark": "02-prime-sieve", "status": "pass", "median_microseconds": 60000},
        {"benchmark": "04-word-frequency", "status": "pass", "median_microseconds": 90000},
        {"benchmark": "05-matrix-multiplication", "status": "pass", "median_microseconds": 120000}
      ]
    }
  ]
}
EOF
