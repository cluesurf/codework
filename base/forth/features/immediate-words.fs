\ IMMEDIATE words execute during compilation of another colon definition
: double-lit ( n -- )
  2 * postpone literal ; immediate

: answer ( -- n )
  [ 21 ] double-lit ;

answer . cr \ 42
