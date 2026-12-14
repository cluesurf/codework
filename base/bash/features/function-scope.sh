#!/usr/bin/env bash

pick_label() {
  local flag=$1
  if (( flag != 0 )); then
    local label="enabled"
  else
    local label="disabled"
  fi
  printf '%s\n' "$label"
}

pick_label 1
pick_label 0
