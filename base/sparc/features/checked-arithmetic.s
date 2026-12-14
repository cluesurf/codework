! Checked unsigned 8-bit add: returns sum in %o0 and overflow flag (0/1) in %o1
.global checked_add_u8
checked_add_u8:
    add %o0, %o1, %o2
    clr %o1
    cmp %o2, 255
    movgu %icc, 1, %o1
    retl
    and %o2, 0xFF, %o0
