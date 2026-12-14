#!/usr/bin/env bash

halvings() {
  local n=$1 steps=0
  while (( n > 1 )); do
    n=$(( n / 2 ))
    (( steps++ ))
  done
  printf '%d\n' "$steps"
}

halvings 1
halvings 16
