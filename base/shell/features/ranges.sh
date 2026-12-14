#!/usr/bin/env bash
# Requires Bash 4+ (or Zsh) for stepped brace ranges.

sum_even_range() {
  local total=0
  local value
  for value in {2..10..2}; do
    total=$((total + value))
  done
  printf '%s\n' "$total"
}

sum_even_range
