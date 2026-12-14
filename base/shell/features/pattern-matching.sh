#!/bin/sh

classify_score() {
  case "$1" in
    100) printf 'perfect\n' ;;
    [89][0-9]) printf 'strong\n' ;;
    [67][0-9]) printf 'passing\n' ;;
    *) printf 'retry\n' ;;
  esac
}

classify_score 100
classify_score 88
classify_score 65
classify_score 42
