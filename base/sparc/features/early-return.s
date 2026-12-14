! first_even(%o0 = nums ptr, %o1 = count) -> first even or -1
.global first_even
first_even:
1:
    cmp %o1, 0
    ble 2f
    nop
    ld [%o0], %o2
    andcc %o2, 1, %g0
    be 3f
    add %o0, 4, %o0
    ba 1b
    sub %o1, 1, %o1
2:
    retl
    mov -1, %o0
3:
    retl
    mov %o2, %o0
