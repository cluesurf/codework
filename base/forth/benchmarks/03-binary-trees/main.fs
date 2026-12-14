decimal

14 value max-depth
4 constant min-depth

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

: make-tree ( depth -- node )
  2 cells allocate throw >r
  dup 0= if
    drop
    0 r@ !
    0 r@ cell+ !
  else
    1-
    dup recurse r@ !
    recurse r@ cell+ !
  then
  r> ;

: check-tree ( node -- n )
  dup @ ?dup if
    recurse >r
    cell+ @ recurse
    r> + 1+
  else
    drop 1
  then ;

: free-tree ( node -- )
  dup @ ?dup if recurse then
  dup cell+ @ ?dup if recurse then
  free throw ;

: run-trees ( -- )
  0 0 0 0 0 0 { eff-max stretch-d long-tree depth iters total }
  first-user-arg dup 0> if
    parse-uint to max-depth
  else
    2drop
  then

  max-depth min-depth 2 + max to eff-max
  eff-max 1+ to stretch-d

  stretch-d make-tree dup check-tree swap free-tree
  ." stretch tree of depth " stretch-d .int 9 emit ."  check: " .int cr

  eff-max make-tree to long-tree

  eff-max 1+ min-depth ?do
    i to depth
    1 eff-max depth - min-depth + lshift to iters
    0 to total
    iters 0 ?do
      depth make-tree dup check-tree total + to total free-tree
    loop
    iters .int 9 emit ."  trees of depth " depth .int 9 emit ."  check: " total .int cr
  2 +loop

  long-tree check-tree
  long-tree free-tree
  ." long lived tree of depth " eff-max .int 9 emit ."  check: " .int cr ;

run-trees
bye
