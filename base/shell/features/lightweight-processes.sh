#!/bin/sh
# Workaround: background subshells execute with isolated process memory and
# stream results back through an atomic pipe to the parent process.

sum_spawned_products() {
  {
    ( printf '%s\n' $((6 * 7)) ) &
    ( printf '%s\n' $((3 * 5)) ) &
    wait
  } | awk '{ sum += $1 } END { print sum }'
}

sum_spawned_products
