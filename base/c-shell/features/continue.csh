#!/bin/csh -f
set items = ( 3 -1 4 -2 5 )
@ sum = 0
foreach item ( $items )
    if ( $item < 0 ) continue
    @ sum += $item
end
echo $sum
