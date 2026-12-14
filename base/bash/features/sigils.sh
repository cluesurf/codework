#!/usr/bin/env bash

count=2
scores=(10 20)
declare -A meta=([active]=1)

total=$(( count + ${#scores[@]} ))
printf 'total=%d active=%d\n' "$total" "${meta[active]}"
