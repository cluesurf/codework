#!/bin/sh

# Subshell function body scopes square strictly inside hypotenuse.
hypotenuse() (
  square() {
    awk -v value="$1" 'BEGIN { print value * value }'
  }

  sum=$(awk -v a="$(square "$1")" -v b="$(square "$2")" 'BEGIN { print a + b }')
  awk -v total="$sum" 'BEGIN { printf "%.1f\n", sqrt(total) }'
)

hypotenuse 3.0 4.0
hypotenuse 5.0 12.0
