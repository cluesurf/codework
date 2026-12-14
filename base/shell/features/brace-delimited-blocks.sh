#!/bin/sh

clamp() {
  value=$1
  low=$2
  high=$3
  if [ "$value" -lt "$low" ]; then {
    printf '%s\n' "$low"
  }
  elif [ "$value" -gt "$high" ]; then {
    printf '%s\n' "$high"
  }
  else {
    printf '%s\n' "$value"
  }
  fi
}

clamp 15 0 10
clamp -3 0 10
clamp 7 0 10
