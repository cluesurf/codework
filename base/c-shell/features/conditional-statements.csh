#!/bin/csh -f
set log = ()
foreach n ( 5 0 -3 )
    if ( $n > 0 ) then
        set log = ( $log pos )
    else if ( $n == 0 ) then
        set log = ( $log zero )
    else
        set log = ( $log neg )
    endif
end
echo "$log"
