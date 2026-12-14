.section .rodata
s_add: .asciz "add"
s_sub: .asciz "sub"
s_mul: .asciz "mul"
jump_table:
    .quad .L1, .L2, .L3
.section .text
.globl dispatchOpcode
dispatchOpcode:
    aghi %r2, -1
    sllg %r2, %r2, 3
    larl %r1, jump_table
    lg %r1, 0(%r2,%r1)
    br %r1
.L1:
    larl %r2, s_add
    br %r14
.L2:
    larl %r2, s_sub
    br %r14
.L3:
    larl %r2, s_mul
    br %r14
