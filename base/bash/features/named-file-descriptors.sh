#!/usr/bin/env bash

output_path=$(mktemp)
exec {out_fd}>"$output_path"
printf 'line one\n' >&"$out_fd"
exec {out_fd}>&-

cat "$output_path"
