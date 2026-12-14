\ EVALUATE parses and executes dynamically constructed Forth source strings
: eval-expr ( c-addr u -- n )
  evaluate ;

s" 6 7 *" eval-expr . cr      \ 42
s" 10 5 2 * +" eval-expr . cr \ 20
