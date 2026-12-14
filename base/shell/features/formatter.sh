#!/bin/sh
# Format deterministically with shfmt: shfmt -i 2 -ci formatter.sh

greet() {
  name=$1
  if [ -n "$name" ]; then
    printf 'Hello, %s!\n' "$name"
  fi
}

greet "Ada"
