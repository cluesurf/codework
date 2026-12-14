#!/usr/bin/env bash

call_counter=0
counts=(10 20 30)

bump_slot() {
  local target_index=$1
  (( counts[call_counter++, target_index] += 5 ))
}

bump_slot 1
printf 'slot=%d calls=%d\n' "${counts[1]}" "$call_counter"
