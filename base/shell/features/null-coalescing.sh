#!/bin/sh

resolve_timeout() {
  printf '%s\n' "${1:-30}"
}

resolve_timeout ""
resolve_timeout 0
resolve_timeout 10
