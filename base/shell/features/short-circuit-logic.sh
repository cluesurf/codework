#!/bin/sh

probe_count=0

probe_side_effect() {
  probe_count=$((probe_count + 1))
  return 0
}

safe_divides() {
  divisor=$1
  dividend=$2
  [ "$divisor" -ne 0 ] && [ $((dividend % divisor)) -eq 0 ]
}

safe_divides 0 10 && printf 'true\n' || printf 'false\n'
true || probe_side_effect
printf 'probe_count=%s\n' "$probe_count"
