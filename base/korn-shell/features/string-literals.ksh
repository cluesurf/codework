#!/usr/bin/env ksh
greeting=$'Hello, "world"\n'
print -r -- "length=${#greeting}"
if [[ $greeting == *$'\n' ]]; then
    print "ends with line feed"
fi
