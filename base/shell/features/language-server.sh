#!/bin/sh
# bash-language-server provides hover docs and go-to-definition for greet.

# Greet a user by name.
greet() {
  name=$1
  printf 'Hello, %s!\n' "$name"
}

greet "Ada"
