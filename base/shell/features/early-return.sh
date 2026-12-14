#!/bin/sh

first_even() {
  for value in "$@"; do
    if [ $((value % 2)) -eq 0 ]; then
      printf '%s\n' "$value"
      return 0
    fi
  done
  printf '%s\n' -1
}

first_even 1 3 8 10
first_even 1 3 5
