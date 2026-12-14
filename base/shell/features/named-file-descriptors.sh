#!/usr/bin/env bash
# Requires Bash 4.1+ (or Zsh) for automatic named file descriptors.

tmp_file=$(mktemp)
exec {out_fd}>"$tmp_file"
printf '%s\n' "line one" >&$out_fd
exec {out_fd}>&-

cat "$tmp_file"
