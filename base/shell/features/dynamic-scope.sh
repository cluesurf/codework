#!/usr/bin/env bash

scale=2

scaled() {
  printf '%s\n' $(( $1 * scale ))
}

with_scale_ten() {
  local scale=10
  scaled "$1"
}

scaled 4
with_scale_ten 4
