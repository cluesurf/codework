#!/bin/sh

greet() {
  name=$1
  punctuation=${2:-"!"}
  printf 'Hello, %s%s\n' "$name" "$punctuation"
}

greet "Ada"
greet "Ada" "?"
