! Unsigned 8-bit saturating add (250+|20=255) and sub (5-|12=0)
.global saturating_u8_ops
saturating_u8_ops:
    mov 250, %o0
    add %o0, 20, %o0
    mov 255, %o2
    cmp %o0, 255
    movgu %icc, %o2, %o0
    mov 5, %o1
    subcc %o1, 12, %o1
    retl
    movcs %icc, %g0, %o1
