#!/usr/bin/env bash

# Double the supplied integer argument
double_value() {
  local n=$1
  printf '%d\n' $(( n * 2 )) # multiply input by 2
}

double_value 6
