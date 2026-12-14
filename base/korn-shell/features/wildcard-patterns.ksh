#!/usr/bin/env ksh
function middle {
    typeset _ y _
    IFS=' ' read -r _ y _ <<< "$1"
    print -r -- "$y"
}

middle "10 20 30"
