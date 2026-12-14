#!/bin/csh -f
foreach n ( 5 -3 0 )
    if ( $n > 0 ) then
        set label = "positive"
    else if ( $n < 0 ) then
        set label = "negative"
    else
        set label = "zero"
    endif
    echo "$n -> $label"
end
