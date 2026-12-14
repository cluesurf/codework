#!/bin/sh

build_greeting() {
  word=$(echo hello)
  greeting="${word} world"
  printf '%s\n' "$greeting"
}

build_greeting
