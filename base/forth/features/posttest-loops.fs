\ BEGIN ... UNTIL runs the body at least once before testing the exit flag
: count-digits ( n -- digits )
  abs 0 swap
  begin
    10 /
    swap 1+ swap
    dup 0=
  until
  drop ;

0 count-digits . cr    \ 1
4096 count-digits . cr \ 4
