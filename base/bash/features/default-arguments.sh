#!/usr/bin/env bash

greet() {
  local name=$1
  local punctuation=${2:-!}
  printf 'Hello, %s%s\n' "$name" "$punctuation"
}

greet "Ada"
greet "Ada" "?"
