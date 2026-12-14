variable count
10 count !

\ A Forth variable pushes its raw memory address for direct dereferencing
: write-through-pointer ( -- value )
  count
  25 swap !
  count @ ;

write-through-pointer . cr \ 25
