#!/bin/sh

classify_sign() {
  number=$1
  if [ "$number" -gt 0 ]; then
    printf 'positive\n'
  elif [ "$number" -lt 0 ]; then
    printf 'negative\n'
  else
    printf 'zero\n'
  fi
}

classify_sign 5
classify_sign -2
classify_sign 0
