#!/usr/bin/env bash

probe_count=0

safe_divides() {
  local divisor=$1 dividend=$2
  (( divisor != 0 && dividend % divisor == 0 ))
}

probe_side_effect() {
  (( probe_count++ ))
  return 0
}

safe_divides 0 10 && echo "divides" || echo "false"
true || probe_side_effect
printf 'probe_count=%d\n' "$probe_count"
