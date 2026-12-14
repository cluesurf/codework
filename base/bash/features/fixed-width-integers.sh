#!/usr/bin/env bash

# Bash arithmetic uses fixed 64-bit signed integers (8 bytes)
declare -i small=$(( 127 & 0xFF ))
declare -i port=$(( 65535 & 0xFFFF ))
declare -i counter=1000000000000

printf 'small=%d (1 byte)\n' "$small"
printf 'port=%d (2 bytes)\n' "$port"
printf 'counter=%d (8 bytes)\n' "$counter"
