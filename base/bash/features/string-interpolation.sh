#!/usr/bin/env bash

format_status() {
  local name=$1
  local unread_count=$2
  printf '%s\n' "Hello, ${name} (${unread_count} unread)"
}

format_status "Ada" 3
