.section ".rodata"
s_add: .asciz "add"
s_sub: .asciz "sub"
s_mul: .asciz "mul"
jump_table:
    .word L1, L2, L3

.section ".text"
.global dispatch_opcode
dispatch_opcode:
    sub %o0, 1, %o0
    sll %o0, 2, %o0
    sethi %hi(jump_table), %o1
    or %o1, %lo(jump_table), %o1
    ld [%o1 + %o0], %o2
    jmpl %o2, %g0
    nop
L1: sethi %hi(s_add), %o0; retl; or %o0, %lo(s_add), %o0
L2: sethi %hi(s_sub), %o0; retl; or %o0, %lo(s_sub), %o0
L3: sethi %hi(s_mul), %o0; retl; or %o0, %lo(s_mul), %o0
