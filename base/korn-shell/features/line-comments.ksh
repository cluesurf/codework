#!/usr/bin/env ksh
# Doubles an integer argument
function double_value {
    typeset -i n=$1
    print $(( n * 2 ))  # multiply input by 2
}

double_value 21
