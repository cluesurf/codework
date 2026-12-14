#!/usr/bin/env ksh
typeset -i total=0 x
for (( x = 1; x < 100; x *= 2 )); do
    (( total += x ))
done
print "$total"
