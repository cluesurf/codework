\ Mask results to $ff for explicit unsigned 8-bit modulo-256 arithmetic
: u8-add ( a b -- sum )
  + $ff and ;

: u8-sub ( a b -- diff )
  - $ff and ;

250 10 u8-add . cr \ 4
2 5 u8-sub . cr    \ 253
