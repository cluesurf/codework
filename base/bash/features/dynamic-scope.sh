#!/usr/bin/env bash

scale=2

scaled() {
  local value=$1
  printf '%d\n' $(( value * scale ))
}

with_scale_ten() {
  local scale=10
  scaled "$1"
}

with_scale_ten 4
scaled 4
