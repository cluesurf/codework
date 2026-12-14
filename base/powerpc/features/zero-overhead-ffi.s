.section .rodata
val_a: .double 3.0
val_b: .double 4.0

.section .text
.extern hypot
.globl call_c_hypot
call_c_hypot:
    mflr 0
    std 0, 16(1)
    stdu 1, -32(1)
    lis 3, val_a@ha; lfd 1, val_a@l(3)
    lis 4, val_b@ha; lfd 2, val_b@l(4)
    bl hypot
    nop
    addi 1, 1, 32
    ld 0, 16(1)
    mtlr 0
    blr
