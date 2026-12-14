#!/bin/csh -f
set counts = ( 10 20 30 )
@ callCounter = 0
@ callCounter++
@ idx = 2
@ counts[$idx] += 5
echo "slot=$counts[$idx] calls=$callCounter"
