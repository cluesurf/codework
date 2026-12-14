.extern malloc
.extern free
.globl sum_and_free
sum_and_free:
    mflr 0
    std 0, 16(1)
    stdu 1, -64(1)
    std 30, 48(1)
    std 31, 56(1)
    li 3, 16
    bl malloc
    nop
    mr 31, 3
    li 4, 5;  stw 4, 0(31)
    li 4, 10; stw 4, 4(31)
    li 4, 15; stw 4, 8(31)
    li 4, 20; stw 4, 12(31)
    lwz 30, 0(31); lwz 4, 4(31); add 30, 30, 4
    lwz 4, 8(31);  add 30, 30, 4
    lwz 4, 12(31); add 30, 30, 4
    mr 3, 31
    bl free
    nop
    li 31, 0
    mr 3, 30
    ld 30, 48(1)
    ld 31, 56(1)
    addi 1, 1, 64
    ld 0, 16(1)
    mtlr 0
    blr
