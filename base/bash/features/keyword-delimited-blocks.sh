#!/usr/bin/env bash

classify_sign() {
  local n=$1
  if (( n > 0 )); then
    printf 'positive\n'
  elif (( n < 0 )); then
    printf 'negative\n'
  else
    printf 'zero\n'
  fi
}

classify_sign 5
classify_sign -3
classify_sign 0
