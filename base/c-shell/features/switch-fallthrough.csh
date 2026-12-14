#!/bin/csh -f
set role = "admin"
set perms = ()
switch ( "$role" )
    case admin:
        set perms = ( $perms delete )
    case editor:
        set perms = ( $perms write )
    case viewer:
        set perms = ( $perms read )
        breaksw
endsw
echo "$perms"
