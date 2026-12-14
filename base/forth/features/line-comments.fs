\ Multiply the integer on top of the data stack by 2
: double-value ( n -- 2n )
  2 * ; \ Multiply n by 2 and leave the result on the stack

6 double-value . cr  \ 12
-3 double-value . cr \ -6
