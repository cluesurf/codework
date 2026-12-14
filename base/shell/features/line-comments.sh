#!/bin/sh

# Double the given integer and print the result.
double_value() {
  number=$1
  printf '%s\n' $((number * 2)) # multiply by 2
}

double_value 6
double_value -3
