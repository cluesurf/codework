.section .rodata
str_add: .asciz "add"
str_sub: .asciz "sub"
str_mul: .asciz "mul"
.balign 8
jump_table:
    .quad .Ladd, .Lsub, .Lmul

.section .text
.globl dispatch_opcode
dispatch_opcode:
    addi t0, a0, -1       # 1-based opcode -> 0-based index
    slli t0, t0, 3
    la t1, jump_table
    add t1, t1, t0
    ld t2, 0(t1)
    jr t2
.Ladd:
    la a0, str_add
    ret
.Lsub:
    la a0, str_sub
    ret
.Lmul:
    la a0, str_mul
    ret
