#!/usr/bin/env ksh
function greet {
    typeset name=$1
    typeset punctuation=${2:-!}
    print -r -- "Hello, ${name}${punctuation}"
}

greet "Ada"
greet "Ada" "?"
