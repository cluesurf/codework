#!/bin/sh

sum_all() {
  total=0
  for value in "$@"; do
    total=$((total + value))
  done
  printf '%s\n' "$total"
}

sum_all 1 2 3 4
sum_all
