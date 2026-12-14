.section .rodata
s_add: .asciz "add"
s_sub: .asciz "sub"
s_mul: .asciz "mul"
jump_table:
    .quad L1, L2, L3

.section .text
.globl dispatch_opcode
dispatch_opcode:
    addi 3, 3, -1
    sldi 3, 3, 3
    lis 4, jump_table@ha
    addi 4, 4, jump_table@l
    ldx 5, 4, 3
    mtctr 5
    bctr
L1: lis 3, s_add@ha; addi 3, 3, s_add@l; blr
L2: lis 3, s_sub@ha; addi 3, 3, s_sub@l; blr
L3: lis 3, s_mul@ha; addi 3, 3, s_mul@l; blr
