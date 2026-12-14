#!/usr/bin/env ksh
(( bin = 2#101010, oct = 8#52, hex = 16#2A ))
if (( bin == oct && oct == hex && bin == 42 )); then
    print "all equal 42"
fi
