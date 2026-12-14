#!/bin/sh

format_status() {
  name=$1
  unread_count=$2
  printf '%s\n' "Hello, ${name} (${unread_count} unread)"
}

format_status "Ada" 3
