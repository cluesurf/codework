#!/bin/sh

sum_positive() {
  total=0
  for item in "$@"; do
    if [ "$item" -lt 0 ]; then
      continue
    fi
    total=$((total + item))
  done
  printf '%s\n' "$total"
}

sum_positive 3 -1 4 -2 5
sum_positive -5 -1
