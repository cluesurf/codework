#!/usr/bin/env bash

add_ten_locally() {
  local amount=$1
  amount=$(( amount + 10 ))
  printf '%d\n' "$amount"
}

price=50
updated=$(add_ten_locally "$price")
printf 'returned=%d price=%d\n' "$updated" "$price"
