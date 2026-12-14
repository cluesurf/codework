#!/bin/csh -f
set primes = ( 2 3 5 7 11 )
set count = $#primes
set first = $primes[1]
set last = $primes[$count]
echo "($count, $first, $last)"
