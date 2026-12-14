#!/bin/sh

readonly MAX_RETRIES=3

total_attempts() {
  extra=$1
  printf '%s\n' $((MAX_RETRIES + extra))
}

total_attempts 2
