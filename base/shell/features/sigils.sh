#!/usr/bin/env bash
# Shell applies the $ sigil on expansion and @ for whole-array access.

summarize_sigils() {
  local count=2
  local -a scores=(10 20)
  local -A meta=([active]=1)

  if (( ${meta[active]} == 1 )); then
    printf '%s\n' $((count + ${#scores[@]}))
  fi
}

summarize_sigils
