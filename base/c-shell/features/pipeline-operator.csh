#!/bin/csh -f
set formatted = `echo " ada lovelace " \
    | sed 's/^ *//; s/ *$//' \
    | tr ' ' '\n' \
    | awk '{print toupper(substr($0,1,1)) substr($0,2)}' \
    | paste -sd ' ' -`
echo "$formatted"
