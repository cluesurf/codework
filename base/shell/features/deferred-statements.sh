#!/bin/sh

run_with_trace() (
  trap 'printf "close\n"' EXIT
  printf 'open\n'
  printf 'work\n'
)

run_with_trace
