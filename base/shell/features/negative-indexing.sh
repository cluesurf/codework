#!/usr/bin/env bash
# Requires Bash 4.3+ (or Zsh) for negative array offsets.

tail_pair() {
  local items=(10 20 30 40 50)
  printf '%s %s\n' "${items[-1]}" "${items[-2]}"
}

tail_pair
