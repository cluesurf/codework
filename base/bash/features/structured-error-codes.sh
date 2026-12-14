#!/usr/bin/env bash

# Shell exit codes and ShellCheck catalog codes (e.g. SC2034) provide stable diagnostics
declare -i count=0

assign_integer() {
  local raw=$1
  if [[ ! $raw =~ ^-?[0-9]+$ ]]; then
    printf 'E_INT_PARSE: invalid integer "%s"\n' "$raw" >&2
    return 65
  fi
  count=$raw
}

assign_integer "abc" || printf 'status=%d count=%d\n' "$?" "$count"
