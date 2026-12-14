.rodata
s_add: .asciz "add"
s_sub: .asciz "sub"
s_mul: .asciz "mul"
.balign 8
jump_table:
    .xword .L1, .L2, .L3
.text
.global dispatch_opcode
// dispatch_opcode(x0 = opcode in 1..3)
dispatch_opcode:
    sub x0, x0, #1
    adr x1, jump_table
    ldr x2, [x1, x0, lsl #3]
    br x2
.L1: adr x0, s_add
    ret
.L2: adr x0, s_sub
    ret
.L3: adr x0, s_mul
    ret
