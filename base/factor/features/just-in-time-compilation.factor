USING: kernel math math.ranges prettyprint sequences words ;
IN: just-in-time-compilation

! Factor JIT-compiles every word to native machine code;
! words with static stack effects compile via the optimizing JIT tier
: sum-step ( n -- total )
    0 swap [1..b] [ + ] each ;

100000 sum-step .             ! 5000050000
\ sum-step word-optimized? .  ! t (compiled to optimized native code)
