#!/bin/csh -f
set divisor = 0
set dividend = 10
@ probeCount = 0

if ( $divisor != 0 && ( $dividend % $divisor == 0 ) ) then
    echo "divides"
else
    echo "false"
endif

true || eval '@ probeCount++'
echo "probeCount=$probeCount"
