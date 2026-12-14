#!/usr/bin/env ksh
function sum_all {
    typeset -i total=0 n
    for n in "$@"; do
        (( total += n ))
    done
    print "$total"
}

sum_all 1 2 3 4
