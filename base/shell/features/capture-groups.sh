#!/usr/bin/env bash

reformat_date() {
  if [[ $1 =~ ^([0-9]{4})-([0-9]{2})-([0-9]{2})$ ]]; then
    printf '%s/%s/%s\n' \
      "${BASH_REMATCH[2]}" "${BASH_REMATCH[3]}" "${BASH_REMATCH[1]}"
  fi
}

reformat_date "2026-12-13"
reformat_date "1999-01-05"
