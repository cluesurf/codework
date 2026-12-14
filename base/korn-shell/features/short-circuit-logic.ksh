#!/usr/bin/env ksh
probe_count=0
function probe_side_effect {
    (( probe_count += 1 ))
    return 0
}

function safe_divides {
    typeset -i divisor=$1 dividend=$2
    (( divisor != 0 && dividend % divisor == 0 ))
}

safe_divides 0 10 && print "divides" || print "safe false"
true || probe_side_effect
print "probe_count=$probe_count"
