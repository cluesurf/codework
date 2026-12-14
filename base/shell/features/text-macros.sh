#!/usr/bin/env bash

shopt -s expand_aliases
alias MAX_VALUE='printf "%s\n" "$(( (left) > (right) ? (left) : (right) ))"'

left=10
right=25
MAX_VALUE

left=$((3 + 4))
right=6
MAX_VALUE
