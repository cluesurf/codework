#!/bin/sh

halvings() {
  number=$1
  steps=0
  while [ "$number" -gt 1 ]; do
    number=$((number / 2))
    steps=$((steps + 1))
  done
  printf '%s\n' "$steps"
}

halvings 16
halvings 1
