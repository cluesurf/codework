#!/usr/bin/env ksh
typeset -i base=10

function add_base {
    print $(( $1 + base ))
}

function caller_scope {
    typeset -i base=100
    add_base 5
}

caller_scope
