#!/usr/bin/env bash

declare -i counts=(10 20)
call_counter=0

bump_slot() {
  counts[call_counter++, 1]+=5
}

bump_slot
printf 'counts: %s\n' "${counts[*]}"
printf 'calls: %s\n' "$call_counter"
