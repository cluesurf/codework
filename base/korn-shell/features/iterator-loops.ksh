#!/usr/bin/env ksh
words=(ant bear cat)
typeset -i total=0
for word in "${words[@]}"; do
    (( total += ${#word} ))
done
print "$total"
