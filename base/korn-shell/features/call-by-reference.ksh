#!/usr/bin/env ksh
function swap_values {
    typeset -n left=$1 right=$2
    typeset tmp=$left
    left=$right
    right=$tmp
}

alpha=10
beta=25
swap_values alpha beta
print "alpha=$alpha beta=$beta"
