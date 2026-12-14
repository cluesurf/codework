; 3-entry jump table indexed by opcode (1..3) in r24
.global dispatch_opcode
dispatch_opcode:
    dec r24
    ldi r30, lo8(pm(jump_table))
    ldi r31, hi8(pm(jump_table))
    add r30, r24
    adc r31, r1
    ijmp
jump_table:
    rjmp L1
    rjmp L2
    rjmp L3
L1: ldi r24, lo8(s_add)
    ret
L2: ldi r24, lo8(s_sub)
    ret
L3: ldi r24, lo8(s_mul)
    ret
s_add: .asciz "add"
s_sub: .asciz "sub"
s_mul: .asciz "mul"
