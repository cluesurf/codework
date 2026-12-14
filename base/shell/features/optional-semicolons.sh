#!/bin/sh

sum_pair() {
  left=$(($1 + 1))
  right=$(($2 + 1))
  printf '%s\n' $((left + right))
}

sum_pair 3 4
sum_pair 0 0
