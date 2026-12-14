#!/usr/bin/env ksh
items=(3 -1 4 -2 5)
typeset -i total=0 item
for item in "${items[@]}"; do
    (( item < 0 )) && continue
    (( total += item ))
done
print "$total"
