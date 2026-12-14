#!/bin/csh -f
# C shell sigils: $ expands values, $# yields list length, $? checks existence
set count = 2
set scores = ( 10 20 )
set active = 1
@ total = $count + $#scores
echo "active=$?active total=$total"
