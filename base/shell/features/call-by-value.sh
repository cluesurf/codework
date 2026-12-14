#!/bin/sh

add_ten_locally() {
  amount=$1
  amount=$((amount + 10))
  printf '%s\n' "$amount"
}

price=50
updated=$(add_ten_locally "$price")
printf 'returned=%s caller=%s\n' "$updated" "$price"
