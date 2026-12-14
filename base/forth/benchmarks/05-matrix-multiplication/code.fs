decimal

0 value input-buf
0 value input-len
0 value scan-pos
0 value mat-n
0 value mat-a
0 value mat-b
0 value mat-c
fvariable aik

create rep-buf 32 allot

: .int ( n -- )
  s>d dup >r dabs <# #s r> sign #> type ;

: .f6 ( F: r -- )
  0 0 0 { scaled neg? n }
  fdup fabs 1e12 f< if
    fdup f0< to neg?
    fabs 1000000e f* 0.5e f+ f>d drop to scaled
    scaled 0= if
      ." 0.000000" exit
    then
    neg? if [char] - emit then
    scaled 1000000 /mod
    .int [char] . emit
    s>d <# # # # # # # #> type
  else
    rep-buf 20 represent if
      if [char] - emit then
      to n
      n 0<= if
        ." 0.000000"
      else
        n 20 min rep-buf swap type
        n 20 > if n 20 - 0 ?do [char] 0 emit loop then
        ." .000000"
      then
    else
      2drop ." 0.000000"
    then
  then ;

: next-token ( -- c-addr u | 0 0 )
  0 { start }
  begin scan-pos input-len < while
    input-buf scan-pos + c@ 32 <= if
      scan-pos 1+ to scan-pos
    else
      scan-pos to start
      begin scan-pos input-len < while
        input-buf scan-pos + c@ 32 > if
          scan-pos 1+ to scan-pos
        else
          input-buf start + scan-pos start - exit
        then
      repeat
      input-buf start + scan-pos start - exit
    then
  repeat
  0 0 ;

: next-float ( -- ) ( F: -- r )
  next-token dup 0= if
    2drop ." Unexpected EOF in matrix input" cr 1 (bye)
  then
  >float 0= if
    ." Invalid float in matrix input" cr 1 (bye)
  then ;

: run-matmul ( path-addr path-len -- )
  0 0 0 0 0 { path-a path-u count irow krow mid idx }
  path-a path-u slurp-file to input-len to input-buf
  0 to scan-pos

  next-token dup 0= if
    2drop ." Empty matrix input" cr 1 (bye)
  then
  0 0 2swap >number 2drop drop to mat-n
  mat-n dup * to count

  count floats allocate throw to mat-a
  count floats allocate throw to mat-b
  count floats allocate throw to mat-c
  mat-c count floats erase

  count 0 ?do
    next-float mat-a i floats + f!
  loop
  count 0 ?do
    next-float mat-b i floats + f!
  loop

  input-buf 0<> if input-buf free throw then

  mat-n 0 ?do
    i mat-n * to irow
    mat-n 0 ?do
      irow i + floats mat-a + f@ aik f!
      i mat-n * to krow
      mat-n 0 ?do
        irow i + floats mat-c +
        dup f@
        aik f@
        krow i + floats mat-b + f@
        f* f+
        f!
      loop
    loop
  loop

  0e
  mat-n 0 ?do
    i mat-n * i + floats mat-c + f@ f+
  loop

  0e
  count 0 ?do
    i floats mat-c + f@ f+
  loop

  mat-n 2/ to mid
  ." size " mat-n .int cr
  fswap
  ." trace " .f6 cr
  ." sum " .f6 cr
  ." corners "
  mat-c f@ .f6 space
  mid mat-n * mid + floats mat-c + f@ .f6 space
  count 1- floats mat-c + f@ .f6 cr

  mat-a free throw
  mat-b free throw
  mat-c free throw ;

