#!/usr/bin/env bash

classify_score() {
  case "$1" in
    100) echo "perfect" ;;
    8[0-9]|9[0-9]) echo "strong" ;;
    6[0-9]|7[0-9]) echo "passing" ;;
    *) echo "retry" ;;
  esac
}

for score in 100 88 65 42; do
  printf '%d -> %s\n' "$score" "$(classify_score "$score")"
done
