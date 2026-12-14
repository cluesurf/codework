#!/bin/csh -f
set mode = 2
if ( $mode == 1 ) then
    set target = L200
else
    set target = L300
endif
goto $target

L200:
set result = "branch-200"
goto done

L300:
set result = "branch-300"

done:
echo "$result"
