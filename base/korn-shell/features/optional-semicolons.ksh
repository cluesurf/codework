#!/usr/bin/env ksh
function sum_pair {
    typeset -i left=$(( $1 + 1 ))
    typeset -i right=$(( $2 + 1 ))
    print $(( left + right ))
}

sum_pair 4 6
