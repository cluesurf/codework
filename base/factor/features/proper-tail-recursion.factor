USING: kernel math prettyprint ;
IN: proper-tail-recursion

! Tail-recursive accumulator sum runs in constant call-stack space
: sum-to ( n acc -- total )
    over 0 <= [
        nip
    ] [
        over + [ 1 - ] dip sum-to
    ] if ;

100000 0 sum-to .  ! 5000050000
