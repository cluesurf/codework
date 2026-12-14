! Unsigned 8-bit wrapping: (250 + 10) & 0xFF = 4, (2 - 5) & 0xFF = 253
.global wrapping_u8
wrapping_u8:
    mov 250, %o0
    add %o0, 10, %o0
    and %o0, 0xFF, %o0
    mov 2, %o1
    sub %o1, 5, %o1
    retl
    and %o1, 0xFF, %o1
