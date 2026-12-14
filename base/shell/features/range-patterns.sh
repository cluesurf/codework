#!/bin/sh

grade() {
  case "$1" in
    100|9[0-9]) printf 'A\n' ;;
    8[0-9]) printf 'B\n' ;;
    [0-7][0-9]|[0-9]) printf 'C\n' ;;
  esac
}

grade 95
grade 80
grade 65
