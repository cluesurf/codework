#!/usr/bin/env bash
# Shell arithmetic uses native 64-bit signed integers; narrower widths use masks.

declare -i small=$((127 & 0x7F))
declare -i port=$((65535 & 0xFFFF))
declare -i counter=1000000000000

printf 'int8=%s (1 byte)\n' "$small"
printf 'uint16=%s (2 bytes)\n' "$port"
printf 'int64=%s (8 bytes)\n' "$counter"
