#!/usr/bin/env bash

mask_a=$((2#1100))
mask_b=$((2#1010))

bit_and=$((mask_a & mask_b))
bit_or=$((mask_a | mask_b))
bit_xor=$((mask_a ^ mask_b))
bit_not=$(( (~mask_a) & 2#1111 ))

printf 'and=%s or=%s xor=%s not4=%s\n' \
  "$bit_and" "$bit_or" "$bit_xor" "$bit_not"
