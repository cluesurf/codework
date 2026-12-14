#!/usr/bin/env bash

printf '%s\n' " ada lovelace " \
  | sed 's/^[[:space:]]*//;s/[[:space:]]*$//' \
  | tr -s ' ' '\n' \
  | awk '{ printf "%s%s ", toupper(substr($0, 1, 1)), substr($0, 2) }' \
  | sed 's/ $/\n/'
