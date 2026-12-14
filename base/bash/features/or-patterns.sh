#!/usr/bin/env bash

is_weekend() {
  case "$1" in
    Sat|Sun) printf 'true\n' ;;
    *) printf 'false\n' ;;
  esac
}

is_weekend "Sat"
is_weekend "Sun"
is_weekend "Wed"
