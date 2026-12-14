#!/usr/bin/env bash

words=("ant" "bear" "cat")
total=0

for word in "${words[@]}"; do
  (( total += ${#word} ))
done

printf '%d\n' "$total"
