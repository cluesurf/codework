#!/usr/bin/env bash

tail_pair() {
  local items=("$@")
  printf '(%s, %s)\n' "${items[-1]}" "${items[-2]}"
}

tail_pair 10 20 30 40 50
