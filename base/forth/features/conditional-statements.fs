create sign-log 64 allot
variable log-len

: append-log ( c-addr u -- )
  dup >r
  sign-log log-len @ + swap move
  r> log-len +! ;

: record-sign ( n -- )
  dup 0> if
    drop s" pos" append-log
  else
    0= if
      s" zero" append-log
    else
      s" neg" append-log
    then
  then ;

0 log-len !  4 record-sign sign-log log-len @ type cr \ pos
0 log-len !  0 record-sign sign-log log-len @ type cr \ zero
0 log-len ! -9 record-sign sign-log log-len @ type cr \ neg
