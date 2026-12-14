#!/usr/bin/env ksh
function clamp {
    typeset -i value=$1 low=$2 high=$3
    (( value < low )) && { print "$low"; return 0; }
    (( value > high )) && { print "$high"; return 0; }
    { print "$value"; }
}

clamp 15 0 10
clamp -3 0 10
clamp 7 0 10
