#!/bin/sh

trim() {
  sed 's/^[[:space:]]*//; s/[[:space:]]*$//'
}

split_words() {
  tr -s '[:space:]' '\n'
}

capitalize_words() {
  awk '{ print toupper(substr($0, 1, 1)) tolower(substr($0, 2)) }' \
    | paste -sd ' ' -
}

normalize_name() {
  printf '%s\n' "$1" | trim | split_words | capitalize_words
}

normalize_name " ada lovelace "
