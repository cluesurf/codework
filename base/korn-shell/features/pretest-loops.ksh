#!/usr/bin/env ksh
function halvings {
    typeset -i n=$1 steps=0
    while (( n > 1 )); do
        (( n /= 2, steps += 1 ))
    done
    print "$steps"
}

halvings 1
halvings 16
