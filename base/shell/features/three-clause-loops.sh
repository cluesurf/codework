#!/usr/bin/env bash

sum_powers_below() {
  local limit=$1
  local total=0
  local value
  for ((value = 1; value < limit; value *= 2)); do
    total=$((total + value))
  done
  printf '%s\n' "$total"
}

sum_powers_below 100
sum_powers_below 10
