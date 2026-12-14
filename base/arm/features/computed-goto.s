@ r0 = opcode (1..3); indexed jump table dispatch
.syntax unified
.global dispatch_op
dispatch_op:
    sub r0, r0, #1
    cmp r0, #2
    bhi .l1
    adr r1, .jump_table
    ldr pc, [r1, r0, lsl #2]
.jump_table:
    .word .l1, .l2, .l3
.l1:
    ldr r0, =str_add
    bx lr
.l2:
    ldr r0, =str_sub
    bx lr
.l3:
    ldr r0, =str_mul
    bx lr
.section .rodata
str_add: .asciz "add"
str_sub: .asciz "sub"
str_mul: .asciz "mul"
