! Load 42 in binary, octal, and hexadecimal and verify equality
.global check_radix_42
check_radix_42:
    mov 0b101010, %o1
    mov 052, %o2
    mov 0x2A, %o3
    cmp %o1, %o2
    bne 1f
    nop
    cmp %o2, %o3
    bne 1f
    nop
    retl
    mov 42, %o0
1:
    retl
    clr %o0
