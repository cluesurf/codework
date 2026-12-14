#!/usr/bin/env bash

total_chars() {
  local total=0
  local word
  for word in "$@"; do
    total=$((total + ${#word}))
  done
  printf '%s\n' "$total"
}

words=("ant" "bear" "cat")
total_chars "${words[@]}"
total_chars
