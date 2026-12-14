USING: continuations kernel math prettyprint ;
IN: first-class-continuations

! Invoking k via continue-with aborts `+ 100` and feeds 5 directly to `10 +`
: abort-branch ( -- n )
    10 [ 5 swap continue-with 100 + ] callcc1 + ;

: normal-branch ( -- n )
    10 [ drop 2 3 + ] callcc1 + ;

abort-branch .   ! 15
normal-branch .  ! 15
