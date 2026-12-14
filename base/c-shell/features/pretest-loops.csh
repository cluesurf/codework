#!/bin/csh -f
foreach start ( 16 1 )
    @ n = $start
    @ steps = 0
    while ( $n > 1 )
        @ n /= 2
        @ steps++
    end
    echo "halvings($start)=$steps"
end
