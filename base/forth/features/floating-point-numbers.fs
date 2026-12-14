3.141592653589793e0 fconstant pi-val

: circle-area ( F: radius -- area )
  fdup f* pi-val f* ;

: nan? ( F: r -- ) ( -- flag )
  fdup f= 0= ;

2.5e0 circle-area f. cr  \ 19.6349540849362
1.0e0 0.0e0 f/ f. cr     \ inf
0.0e0 0.0e0 f/ nan? . cr \ -1 (true)
