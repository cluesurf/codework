#!/usr/bin/env bash

left_shift=$((3 << 2))
arith_right=$((-16 >> 2))
logical_right=$(( (-16 & 0xFFFFFFFF) >> 2 ))

printf '%s %s %s\n' "$left_shift" "$arith_right" "$logical_right"
