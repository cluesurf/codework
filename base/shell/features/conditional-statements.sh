#!/usr/bin/env bash

log=()

record_sign() {
  local number=$1
  if (( number > 0 )); then
    log+=("pos")
  elif (( number == 0 )); then
    log+=("zero")
  else
    log+=("neg")
  fi
}

record_sign 4
record_sign 0
record_sign -9
printf '%s\n' "${log[*]}"
