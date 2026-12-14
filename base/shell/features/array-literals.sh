#!/usr/bin/env bash

inspect_primes() {
  local primes=(2 3 5 7 11)
  local count=${#primes[@]}
  printf '%s %s %s\n' "$count" "${primes[0]}" "${primes[$((count - 1))]}"
}

inspect_primes
