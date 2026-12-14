create sample-a 1 , 3 , 8 , 10 ,
create sample-b 1 , 3 , 5 ,

\ UNLOOP discards loop parameters before EXIT returns early from a DO loop
: first-even ( addr count -- n )
  0 ?do
    dup i cells + @
    dup 1 and 0= if
      nip unloop exit
    then
    drop
  loop
  drop -1 ;

sample-a 4 first-even . cr \ 8
sample-b 3 first-even . cr \ -1
