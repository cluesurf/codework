#!/usr/bin/env bash
# Requires Bash 4+ for associative arrays.

declare -A scores=([ada]=95 [lin]=88 [sam]=91)
scores[lin]=92

printf '%s\n' "${scores[lin]}"
printf '%s\n' "${scores[ada]}"
