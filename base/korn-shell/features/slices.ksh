#!/usr/bin/env ksh
items=(10 20 30 40 50)
typeset -i total=0 n
for n in "${items[@]:1:3}"; do
    (( total += n ))
done
print "$total"
