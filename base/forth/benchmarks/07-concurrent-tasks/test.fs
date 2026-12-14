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

16 cells allocate throw value user-arg-addrs
16 cells allocate throw value user-arg-lens
0 value user-arg-count

: ends-with-fs? ( c-addr u -- flag )
  dup 3 >= if
    + 3 - 3 s" .fs" compare 0=
  else
    2drop false
  then ;

: collect-user-args ( -- )
  0 { skipped-script }
  1 begin dup argc @ < while
    dup arg 2dup s" -e" compare 0= if
      2drop 2 +
    else
      skipped-script 0= if
        2dup ends-with-fs? if
          2drop 1 to skipped-script 1 +
        else
          user-arg-count 16 < if
            user-arg-count cells user-arg-lens + !
            user-arg-count cells user-arg-addrs + !
            user-arg-count 1+ to user-arg-count
          else
            2drop
          then
          1+
        then
      else
        user-arg-count 16 < if
          user-arg-count cells user-arg-lens + !
          user-arg-count cells user-arg-addrs + !
          user-arg-count 1+ to user-arg-count
        else
          2drop
        then
        1+
      then
    then
  repeat
  drop ;

: get-user-arg ( idx -- c-addr u )
  dup user-arg-count < if
    dup cells user-arg-addrs + @ swap cells user-arg-lens + @
  else
    drop 0 0
  then ;

: main ( -- )
  4 { conc }
  collect-user-args
  user-arg-count 2 < if
    ." Usage: main.fs <base_url> <jobs_file> [concurrency]" cr
    1 (bye)
  then
  user-arg-count 3 >= if
    2 get-user-arg parse-uint to conc
  then
  0 get-user-arg 1 get-user-arg conc run-concurrent ;

main
bye
