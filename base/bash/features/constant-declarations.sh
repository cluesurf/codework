#!/usr/bin/env bash

readonly MAX_RETRIES=3

total_attempts() {
  local extra=$1
  printf '%d\n' $(( MAX_RETRIES + extra ))
}

total_attempts 2
