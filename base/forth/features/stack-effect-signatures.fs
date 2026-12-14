\ Forth stack-effect signatures document consumed and produced stack items
: add-one ( n -- n' )
  1+ ;

: apply-twice ( x xt -- x' )
  dup >r execute r> execute ;

\ Guard a unary word ( x -- y ) against stack-effect arity mismatches
: check-unary ( x xt -- y )
  depth 1- >r
  execute
  depth r> <> abort" stack effect mismatch" ;

3 ' add-one apply-twice . cr \ 5
3 ' add-one check-unary . cr \ 4
