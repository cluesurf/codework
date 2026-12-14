#!/usr/bin/env ksh
value="42"

function parse_and_double {
    typeset -i value=$1
    function double_it {
        typeset -i value=$(( $1 * 2 ))
        print "$value"
    }
    double_it "$value"
}

parse_and_double "$value"
