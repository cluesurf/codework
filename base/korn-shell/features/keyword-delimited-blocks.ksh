#!/usr/bin/env ksh
function classify_sign {
    typeset -i n=$1
    if (( n > 0 )); then
        print "positive"
    elif (( n < 0 )); then
        print "negative"
    else
        print "zero"
    fi
}

classify_sign 5
classify_sign -2
classify_sign 0
