\ BEGIN ... WHILE ... REPEAT tests the condition before entering the body
: halvings ( n -- count )
  0 swap
  begin
    dup 1 >
  while
    2 /
    swap 1+ swap
  repeat
  drop ;

16 halvings . cr \ 4
1 halvings . cr  \ 0
