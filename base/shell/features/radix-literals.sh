#!/usr/bin/env bash

binary=$((2#101010))
octal=$((8#52))
hexadecimal=$((0x2A))

if (( binary == octal && octal == hexadecimal )); then
  printf '%s %s %s\n' "$binary" "$octal" "$hexadecimal"
fi
