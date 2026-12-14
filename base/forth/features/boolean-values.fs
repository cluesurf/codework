true constant is-ready
false constant has-error

\ Canonical Forth flags are -1 (true) and 0 (false)
is-ready has-error invert and . cr \ -1 (true)
is-ready invert has-error or . cr  \ 0  (false)
false 3 5 > or . cr                \ 0  (false)

\ Any non-zero integer is treated as true by IF
: truthy? ( n -- flag )
  if true else false then ;

1 truthy? . cr \ -1 (true)
0 truthy? . cr \ 0  (false)
