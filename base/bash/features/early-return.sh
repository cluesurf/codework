#!/usr/bin/env bash

first_even() {
  local value
  for value in "$@"; do
    if (( value % 2 == 0 )); then
      printf '%d\n' "$value"
      return 0
    fi
  done
  printf '%d\n' -1
  return 1
}

first_even 1 3 8 10
first_even 1 3 5 || true
