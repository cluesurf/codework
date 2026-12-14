#!/bin/csh -f
set triple = ( 10 20 30 )
switch ( "${triple[1]}:${triple[2]}:${triple[3]}" )
    case *:*:*:
        set middle = $triple[2]
        breaksw
    default:
        set middle = 0
        breaksw
endsw
echo $middle
