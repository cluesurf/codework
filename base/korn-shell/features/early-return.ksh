#!/usr/bin/env ksh
function first_even {
    typeset -i n
    for n in "$@"; do
        if (( n % 2 == 0 )); then
            print "$n"
            return 0
        fi
    done
    print -1
}

first_even 3 5 8 10
first_even 1 3 5
