decimal

4 constant min-depth

: .int ( n -- )
  s>d dup >r dabs <# #s r> sign #> type ;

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

: run-trees ( max-depth -- )
  0 0 0 0 0 0 { max-depth eff-max stretch-d long-tree depth iters total }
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
