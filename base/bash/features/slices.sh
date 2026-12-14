#!/usr/bin/env bash

items=(10 20 30 40 50)
slice=("${items[@]:1:3}")
sum=0

for value in "${slice[@]}"; do
  (( sum += value ))
done

printf '%d\n' "$sum"
