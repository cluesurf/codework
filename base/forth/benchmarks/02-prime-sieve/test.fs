decimal

: load-code ( -- )
  sourcefilename { addr len }
  begin len 0> if addr len + 1- c@ [char] / <> else false then while
    len 1- to len
  repeat
  len 7 + allocate throw { buf }
  addr buf len cmove
  s" code.fs" buf len + swap cmove
  buf len 7 + included
  buf free throw ;
load-code

: .int ( n -- )
  s>d dup >r dabs <# #s r> sign #> type ;

: ends-with-fs? ( c-addr u -- flag )
  dup 3 >= if
    + 3 - 3 s" .fs" compare 0=
  else
    2drop false
  then ;

: parse-uint ( c-addr u -- n )
  0 0 2swap >number 2drop drop ;

: first-user-arg ( -- c-addr u | 0 0 )
  0 { skipped-script }
  1 begin dup argc @ < while
    dup arg 2dup s" -e" compare 0= if
      2drop 2 +
    else
      skipped-script 0= if
        2dup ends-with-fs? if
          2drop 1 to skipped-script 1 +
        else
          rot drop exit
        then
      else
        rot drop exit
      then
    then
  repeat
  drop 0 0 ;

: main ( -- )
  1000000 { limit }
  first-user-arg dup 0> if
    parse-uint to limit
  else
    2drop
  then
  limit sieve-primes { cnt last sum }
  cnt .int space last .int space sum .int cr ;

main
bye
