decimal

1 constant err-syntax
2 constant err-unbound
3 constant err-unknown-fn
4 constant err-arity
5 constant err-divzero

1 constant nk-num
2 constant nk-var
3 constant nk-neg
4 constant nk-bin
5 constant nk-let
6 constant nk-call

16 cells allocate throw value user-arg-addrs
16 cells allocate throw value user-arg-lens
0 value user-arg-count

0 value input-buf
0 value input-len

1024 value tok-cap
0 value tok-addrs
0 value tok-lens
0 value tok-count
0 value tok-pos

\ Each AST node is 4 cells + 1 float
4 cells 1 floats + constant node-size
4096 value ast-cap
0 value ast-buf
0 value ast-used

256 constant env-cap
env-cap cells allocate throw value env-addrs
env-cap cells allocate throw value env-lens
env-cap floats allocate throw value env-vals
0 value env-depth

create rep-buf 32 allot

: .int ( n -- )
  s>d dup >r dabs <# #s r> sign #> type ;

: .f6 ( F: r -- )
  0 0 0 { scaled neg? n }
  fdup fabs 1e-12 f< if
    fdrop ." 0.000000" exit
  then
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

: ws-char? ( ch -- flag )
  dup 32 = over 9 = or over 10 = or swap 13 = or ;

: push-token ( c-addr u -- )
  tok-count tok-cap >= if
    tok-cap 2 * to tok-cap
    tok-addrs tok-cap cells resize throw to tok-addrs
    tok-lens tok-cap cells resize throw to tok-lens
  then
  tok-count cells tok-lens + !
  tok-count cells tok-addrs + !
  tok-count 1+ to tok-count ;

: tokenize-line ( c-addr u -- )
  0 0 0 0 0 { addr len i j ch }
  to len to addr
  0 to tok-count
  0 to tok-pos
  0 to i
  begin i len < while
    addr i + c@ to ch
    ch ws-char? if
      i 1+ to i
    else
      ch [char] ( = ch [char] ) = or if
        addr i + 1 push-token
        i 1+ to i
      else
        i to j
        begin j len < while
          addr j + c@ to ch
          ch ws-char? 0= ch [char] ( <> and ch [char] ) <> and while
          j 1+ to j
        repeat
        addr i + j i - push-token
        j to i
      then
    then
  repeat ;

: cur-tok ( -- c-addr u )
  tok-pos tok-count >= if err-syntax throw then
  tok-pos cells tok-addrs + @
  tok-pos cells tok-lens + @ ;

: next-tok ( -- c-addr u )
  cur-tok
  tok-pos 1+ to tok-pos ;

: tok= ( c-addr1 u1 c-addr2 u2 -- flag )
  compare 0= ;

: digit? ( ch -- flag )
  dup [char] 0 >= swap [char] 9 <= and ;

: alpha? ( ch -- flag )
  dup [char] A >= over [char] Z <= and
  over [char] a >= 2 pick [char] z <= and or
  swap [char] _ = or ;

: alnum? ( ch -- flag )
  dup alpha? swap digit? or ;

: valid-num? ( c-addr u -- flag )
  0 0 0 { addr len i }
  to len to addr
  len 0= if false exit then
  0 to i
  addr i + c@ [char] - = if
    i 1+ to i
    i len >= if false exit then
  then
  addr i + c@ digit? 0= if false exit then
  begin i len < while
    addr i + c@ digit? while
    i 1+ to i
  repeat
  i len = if true exit then
  addr i + c@ [char] . <> if false exit then
  i 1+ to i
  i len >= if false exit then
  addr i + c@ digit? 0= if false exit then
  begin i len < while
    addr i + c@ digit? while
    i 1+ to i
  repeat
  i len = ;

: valid-ident? ( c-addr u -- flag )
  0 0 0 { addr len i }
  to len to addr
  len 0= if false exit then
  addr c@ alpha? 0= if false exit then
  1 to i
  begin i len < while
    addr i + c@ alnum? 0= if false exit then
    i 1+ to i
  repeat
  true ;

: alloc-node ( -- node-idx )
  ast-used ast-cap >= if
    ast-cap 2 * to ast-cap
    ast-buf ast-cap node-size * resize throw to ast-buf
  then
  ast-used
  ast-used 1+ to ast-used ;

: >node ( node-idx -- addr )
  node-size * ast-buf + ;

: node-kind ( node-addr -- addr ) ;
: node-a ( node-addr -- addr ) cell+ ;
: node-b ( node-addr -- addr ) 2 cells + ;
: node-c ( node-addr -- addr ) 3 cells + ;
: node-f ( node-addr -- addr ) 4 cells + ;

: parse-expr ( -- node-idx )
  0 0 0 0 0 0 0 0 0 { addr len node idx val body argc args-buf op }
  next-tok to len to addr
  addr len s" )" tok= if err-syntax throw then
  addr len s" (" tok= 0= if
    addr len valid-num? if
      addr len >float 0= if err-syntax throw then
      alloc-node to idx
      idx >node to node
      nk-num node node-kind !
      node node-f f!
      idx exit
    then
    addr len valid-ident? if
      alloc-node to idx
      idx >node to node
      nk-var node node-kind !
      addr node node-a !
      len node node-b !
      idx exit
    then
    err-syntax throw
  then

  cur-tok to len to addr
  addr len s" )" tok= if err-syntax throw then
  tok-pos 1+ to tok-pos

  addr len s" let" tok= if
    next-tok to len to addr
    addr len valid-ident? 0= if err-syntax throw then
    recurse to val
    recurse to body
    next-tok s" )" tok= 0= if err-syntax throw then
    alloc-node to idx
    idx >node to node
    nk-let node node-kind !
    addr node node-a !
    len node node-b !
    val node node-c !
    body node node-f !
    idx exit
  then

  addr len s" call" tok= if
    next-tok to len to addr
    addr len valid-ident? 0= if err-syntax throw then
    16 cells allocate throw to args-buf
    0 to argc
    begin
      cur-tok s" )" tok= 0=
    while
      argc 16 >= if args-buf free throw err-syntax throw then
      recurse argc cells args-buf + !
      argc 1+ to argc
    repeat
    tok-pos 1+ to tok-pos
    alloc-node to idx
    idx >node to node
    nk-call node node-kind !
    addr node node-a !
    len node node-b !
    argc node node-c !
    args-buf node node-f !
    idx exit
  then

  addr len s" neg" tok= if 1 else
  addr len s" +" tok= if 2 else
  addr len s" -" tok= if 3 else
  addr len s" *" tok= if 4 else
  addr len s" /" tok= if 5 else
    0
  then then then then then
  to op
  op 0= if err-syntax throw then

  16 cells allocate throw to args-buf
  0 to argc
  begin
    cur-tok s" )" tok= 0=
  while
    argc 16 >= if args-buf free throw err-arity throw then
    recurse argc cells args-buf + !
    argc 1+ to argc
  repeat
  tok-pos 1+ to tok-pos

  op 1 = if
    argc 1 <> if args-buf free throw err-arity throw then
    alloc-node to idx
    idx >node to node
    nk-neg node node-kind !
    args-buf @ node node-a !
    args-buf free throw
    idx exit
  then

  argc 2 <> if args-buf free throw err-arity throw then
  alloc-node to idx
  idx >node to node
  nk-bin node node-kind !
  op node node-a !
  args-buf @ node node-b !
  args-buf cell+ @ node node-c !
  args-buf free throw
  idx ;

: check-finite ( F: r -- r )
  fdup fdup f- f0= 0= if err-divzero throw then ;

: lookup-env ( c-addr u -- float-addr )
  0 0 0 { addr len idx }
  to len to addr
  env-depth 1- to idx
  begin idx 0>= while
    idx cells env-addrs + @
    idx cells env-lens + @
    addr len tok= if
      env-vals idx floats + exit
    then
    idx 1- to idx
  repeat
  err-unbound throw ;

: push-env ( c-addr u -- ) ( F: r -- )
  env-depth env-cap >= if err-syntax throw then
  env-depth cells env-lens + !
  env-depth cells env-addrs + !
  env-vals env-depth floats + f!
  env-depth 1+ to env-depth ;

: eval-node ( node-idx -- ) ( F: -- r )
  0 0 0 0 0 0 0 0 0 { node kind addr len argc args-buf op fnid expected-arity }
  >node to node
  node node-kind @ to kind
  kind nk-num = if
    node node-f f@ exit
  then
  kind nk-var = if
    node node-a @ node node-b @ lookup-env f@ exit
  then
  kind nk-neg = if
    node node-a @ recurse fnegate exit
  then
  kind nk-bin = if
    node node-a @ to op
    node node-b @ recurse
    node node-c @ recurse
    op 2 = if f+ else
    op 3 = if f- else
    op 4 = if f* else
      fdup f0= if err-divzero throw then
      f/
    then then then
    check-finite exit
  then
  kind nk-let = if
    node node-c @ recurse
    node node-a @ node node-b @ push-env
    node node-f @ recurse
    env-depth 1- to env-depth
    exit
  then
  kind nk-call = if
    node node-a @ to addr
    node node-b @ to len
    node node-c @ to argc
    node node-f @ to args-buf
    addr len s" abs" tok= if 1 to fnid 1 to expected-arity else
    addr len s" min" tok= if 2 to fnid 2 to expected-arity else
    addr len s" max" tok= if 3 to fnid 2 to expected-arity else
    addr len s" pow" tok= if 4 to fnid 2 to expected-arity else
    addr len s" clamp" tok= if 5 to fnid 3 to expected-arity else
      0 to fnid 0 to expected-arity
    then then then then then
    fnid 0= if err-unknown-fn throw then
    argc expected-arity <> if err-arity throw then
    argc 0 ?do
      i cells args-buf + @ recurse
    loop
    fnid 1 = if fabs else
    fnid 2 = if fmin else
    fnid 3 = if fmax else
    fnid 4 = if f** else
      frot frot fmax fmin
    then then then then
    check-finite exit
  then
  err-syntax throw ;

: free-call-args ( -- )
  0 0 { idx node }
  0 to idx
  begin idx ast-used < while
    idx >node to node
    node node-kind @ nk-call = if
      node node-f @ ?dup if free throw then
    then
    idx 1+ to idx
  repeat ;

: eval-one-line ( c-addr u -- )
  0 to ast-used
  0 to env-depth
  tokenize-line
  parse-expr
  tok-pos tok-count <> if err-syntax throw then
  eval-node ;

: trim-slice ( c-addr u -- c-addr' u' )
  begin dup 0> if over c@ ws-char? else false then while
    1- swap 1+ swap
  repeat
  begin dup 0> if 2dup + 1- c@ ws-char? else false then while
    1-
  repeat ;

: handle-line ( c-addr u -- )
  0 { err }
  trim-slice
  dup 0= if 2drop exit then
  over c@ [char] # = if 2drop exit then
  ['] eval-one-line catch to err
  free-call-args
  err 0= if
    ." ok " .f6 cr
  else
    begin fdepth 0> while fdrop repeat
    err err-syntax = if ." error syntax_error" cr else
    err err-unbound = if ." error unbound_variable" cr else
    err err-unknown-fn = if ." error unknown_function" cr else
    err err-arity = if ." error arity_mismatch" cr else
    err err-divzero = if ." error division_by_zero" cr else
      ." error syntax_error" cr
    then then then then then
  then ;

: run-eval ( -- )
  0 0 { pos line-start }
  collect-user-args
  user-arg-count 1 < if
    ." Usage: main.fs <input_file>" cr
    1 (bye)
  then

  tok-cap cells allocate throw to tok-addrs
  tok-cap cells allocate throw to tok-lens
  ast-cap node-size * allocate throw to ast-buf

  0 get-user-arg slurp-file to input-len to input-buf
  0 to pos
  0 to line-start
  begin pos input-len < while
    input-buf pos + c@ 10 = if
      input-buf line-start + pos line-start - handle-line
      pos 1+ to line-start
    then
    pos 1+ to pos
  repeat
  line-start input-len < if
    input-buf line-start + input-len line-start - handle-line
  then

  input-buf 0<> if input-buf free throw then
  tok-addrs free throw
  tok-lens free throw
  ast-buf free throw ;

run-eval
bye
