#!/usr/bin/env bash

sum=0
for (( x = 1; x < 100; x *= 2 )); do
  (( sum += x ))
done

printf '%d\n' "$sum"
