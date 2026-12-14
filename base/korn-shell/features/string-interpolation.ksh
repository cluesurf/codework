#!/usr/bin/env ksh
function format_status {
    typeset name=$1
    typeset -i unread_count=$2
    print -r -- "Hello, ${name} (${unread_count} unread)"
}

format_status "Ada" 3
