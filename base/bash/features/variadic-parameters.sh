#!/usr/bin/env bash

sum_all() {
  local total=0 value
  for value in "$@"; do
    (( total += value ))
  done
  printf '%d\n' "$total"
}

sum_all 1 2 3 4
