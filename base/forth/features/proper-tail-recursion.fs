\ ANS Forth does not guarantee TCO for RECURSE, so tail recursion lowers
\ cleanly to BEGIN ... WHILE ... REPEAT for constant O(1) stack space
: sum-to ( n acc -- total )
  begin
    over 0>
  while
    over +
    swap 1- swap
  repeat
  nip ;

100000 0 sum-to . cr \ 5000050000
