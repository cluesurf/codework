#!/usr/bin/env ksh
function is_weekend {
    case "$1" in
        Sat|Sun) print "true" ;;
        *)       print "false" ;;
    esac
}

is_weekend "Sat"
is_weekend "Wed"
