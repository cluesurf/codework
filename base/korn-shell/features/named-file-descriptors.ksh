#!/usr/bin/env ksh
tmp_file=$(mktemp)
exec {out_fd}>"$tmp_file"
print -u "$out_fd" "line one"
exec {out_fd}>&-
cat "$tmp_file"
