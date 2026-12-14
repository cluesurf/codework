#!/usr/bin/env bash

value="42"

shadow_demo() {
  local value=$((value))
  printf 'parsed: %s\n' "$value"
  local value=$((value * 2))
  printf 'doubled: %s\n' "$value"
}

shadow_demo
printf 'outer: %s\n' "$value"
