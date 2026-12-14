#!/bin/sh

sum_squares() {
  start=$1
  finish=$2
  total=0
  for index in $(seq "$start" "$finish"); do
    total=$((total + index * index))
  done
  printf '%s\n' "$total"
}

sum_squares 1 5
sum_squares 1 3
