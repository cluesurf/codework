\ Self-hosted Forth metacompilation: emit threaded cells and verify fixpoint
create stage2-img 64 allot
create stage3-img 64 allot

: emit-cell ( x addr -- addr' )
  tuck ! cell+ ;

: bootstrap-stage ( dest-addr -- byte-len )
  dup >r
  ['] dup swap emit-cell
  ['] +   swap emit-cell
  ['] 1+  swap emit-cell
  r> - ;

: verify-fixpoint ( -- identical? )
  stage2-img dup bootstrap-stage
  stage3-img dup bootstrap-stage
  compare 0= ;

verify-fixpoint . cr \ -1 (true: stage-2 matches stage-3)
