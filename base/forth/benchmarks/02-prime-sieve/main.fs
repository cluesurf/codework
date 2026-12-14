decimal

1000000 value sieve-limit
0 value flags-ptr
0 value prime-count
0 value last-prime
0 value prime-sum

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

: run-sieve ( -- )
  first-user-arg dup 0> if
    parse-uint to sieve-limit
  else
    2drop
  then

  sieve-limit 2 < if
    ." 0 0 0" cr exit
  then

  sieve-limit 1+ allocate throw to flags-ptr
  flags-ptr sieve-limit 1+ 1 fill
  0 flags-ptr c!
  0 flags-ptr 1+ c!

  2 begin dup dup * sieve-limit <= while
    dup flags-ptr + c@ 0<> if
      dup dup * begin dup sieve-limit <= while
        0 over flags-ptr + c!
        over +
      repeat
      drop
    then
    1+
  repeat
  drop

  0 to prime-count
  0 to last-prime
  0 to prime-sum

  sieve-limit 1+ 2 ?do
    i flags-ptr + c@ 0<> if
      prime-count 1+ to prime-count
      i to last-prime
      prime-sum i + to prime-sum
    then
  loop

  flags-ptr free throw
  prime-count .int space last-prime .int space prime-sum .int cr ;

run-sieve
bye
