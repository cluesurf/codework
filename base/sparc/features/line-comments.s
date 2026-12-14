! Double the 32-bit integer argument in register %o0
.global double_value
double_value:
    retl
    add %o0, %o0, %o0  ! Multiply n by 2 in the branch delay slot
