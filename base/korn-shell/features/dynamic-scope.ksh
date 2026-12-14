#!/usr/bin/env ksh
scale=2

function scaled {
    print $(( $1 * scale ))
}

function with_scale_ten {
    scale=10 scaled "$1"
}

with_scale_ten 4
scaled 4
