#!/usr/bin/env bash

record_sign() {
  local n=$1
  declare -n log_ref=$2
  if (( n > 0 )); then
    log_ref+=("pos")
  elif (( n == 0 )); then
    log_ref+=("zero")
  else
    log_ref+=("neg")
  fi
}

entries=()
record_sign 7 entries
record_sign 0 entries
record_sign -4 entries
printf '%s\n' "${entries[*]}"
