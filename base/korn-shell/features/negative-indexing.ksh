#!/usr/bin/env ksh
function tail_pair {
    typeset -n items=$1
    print "${items[-1]} ${items[-2]}"
}

nums=(10 20 30 40 50)
tail_pair nums
