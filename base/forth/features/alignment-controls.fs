64 constant cache-line-align

\ Advance dictionary pointer HERE to the next n-byte boundary
: align-to ( n -- )
  here over mod dup if
    - allot
  else
    2drop
  then ;

cache-line-align align-to
create cache-line-counter
  0 ,
  cache-line-align 1 cells - allot

cache-line-align . cr          \ 64
cache-line-counter 64 mod . cr \ 0
