\ ?DO ... LOOP iterates cleanly across a bounded integer range
: sum-squares ( start end -- sum )
  0 -rot
  1+ swap ?do
    i dup * +
  loop ;

1 5 sum-squares . cr \ 55
1 3 sum-squares . cr \ 14
