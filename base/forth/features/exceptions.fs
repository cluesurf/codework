-100 constant err-non-positive

: parse-positive ( c-addr u -- n )
  dup 0= if err-non-positive throw then
  over c@ [char] - = if err-non-positive throw then
  0. 2swap >number
  0<> if err-non-positive throw then
  2drop dup 0<= if err-non-positive throw then ;

: safe-positive ( c-addr u -- n )
  ['] parse-positive catch if
    2drop 0
  then ;

s" 12" safe-positive . cr \ 12
s" -4" safe-positive . cr \ 0
