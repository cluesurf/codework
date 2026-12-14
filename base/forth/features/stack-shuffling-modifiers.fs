\ Structured stack combinators built on the return stack without locals
: dip ( x y xt -- x' y )
  swap >r execute r> ;

: both ( a b xt -- a' b' )
  dup >r dip r> execute ;

: square ( n -- n^2 )
  dup * ;

: sum-squares ( a b -- sum )
  ['] square both + ;

3 4 sum-squares . cr  \ 25
5 12 sum-squares . cr \ 169
