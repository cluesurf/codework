#!/usr/bin/env ksh
function record_sign {
    typeset -i n=$1
    typeset -n log=$2
    if (( n > 0 )); then
        log+=(pos)
    elif (( n == 0 )); then
        log+=(zero)
    else
        log+=(neg)
    fi
}

entries=()
record_sign -5 entries
print -- "${entries[@]}"
