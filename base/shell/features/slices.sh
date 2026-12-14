#!/usr/bin/env bash

items=(10 20 30 40 50)
total=0
for value in "${items[@]:1:3}"; do
  total=$((total + value))
done

printf '%s\n' "$total"
