#!/bin/sh

readonly port=8080
next_port=$((port + 1))
printf '%s\n' "$next_port"

# Attempting to reassign a readonly variable fails at runtime.
if ! ( port=9090 ) 2>/dev/null; then
  printf 'immutable\n'
fi
