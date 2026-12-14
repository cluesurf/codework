#!/bin/csh -f
set words = ( ant bear cat )
@ total = 0
foreach word ( $words )
    set len = `printf "%s" "$word" | wc -c`
    @ total += $len
end
echo $total
