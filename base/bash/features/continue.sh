#!/usr/bin/env bash

items=(3 -1 4 -2 5)
sum=0

for item in "${items[@]}"; do
  if (( item < 0 )); then
    continue
  fi
  (( sum += item ))
done

printf '%d\n' "$sum"
