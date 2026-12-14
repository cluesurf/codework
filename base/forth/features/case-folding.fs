\ Forth dictionary lookups fold ASCII letter case by default
variable TotalCount
0 TotalCount !

: increment-total ( -- )
  1 totalcount +! ;

: run-counter ( -- n )
  0 TotalCount !
  increment-total
  increment-total
  TOTALCOUNT @ ;

run-counter . cr \ 2
