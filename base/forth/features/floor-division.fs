\ ANS Forth FM/MOD performs floored division; SM/REM truncates toward zero
: floor-div ( a b -- q )
  swap s>d rot fm/mod nip ;

: trunc-div ( a b -- q )
  swap s>d rot sm/rem nip ;

7 2 floor-div . cr   \ 3
-7 2 floor-div . cr  \ -4
-7 -2 floor-div . cr \ 3
-7 2 trunc-div . cr  \ -3
