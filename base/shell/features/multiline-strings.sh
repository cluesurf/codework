#!/bin/sh

address="Line 1
Line 2"

printf '%s\n' "$address"
printf 'lines: %s\n' "$(printf '%s\n' "$address" | wc -l | tr -d ' ')"
