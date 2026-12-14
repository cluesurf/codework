.extern abs
.globl call_libc_abs
call_libc_abs:
    mflr 0
    std 0, 16(1)
    stdu 1, -48(1)
    std 31, 40(1)
    li 3, -42
    bl abs
    nop
    mr 31, 3
    li 3, 17
    bl abs
    nop
    mr 4, 3
    mr 3, 31
    ld 31, 40(1)
    addi 1, 1, 48
    ld 0, 16(1)
    mtlr 0
    blr
