#!/usr/bin/env bash

sum_pair() {
  local a=$1
  local b=$2
  local left=$(( a + 1 ))
  local right=$(( b + 1 ))
  printf '%d\n' $(( left + right ))
}

sum_pair 3 4
