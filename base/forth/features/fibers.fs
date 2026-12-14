\ Cooperative fiber via return-stack continuation swap (Forth tasker idiom)
: yield ( -- )
  r> r> swap >r >r ;

: resume ( -- )
  r> r> swap >r >r ;

: two-step-fiber ( -- )
  yield
  s" step1" yield
  s" step2" ;

: run-two-step-fiber ( -- )
  two-step-fiber
  resume type cr \ step1
  resume type cr \ step2
  ;

run-two-step-fiber
