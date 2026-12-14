\ Run directly via the Forth interpreter with zero build artifacts:
\   gforth source-interpretation.fs -e bye

: greet ( -- )
  ." Hello, Ada!" cr ;

greet
