#!/usr/bin/env bash

middle() {
  local _ y _
  read -r _ y _ <<< "$1"
  printf '%s\n' "$y"
}

middle "alpha beta gamma"
