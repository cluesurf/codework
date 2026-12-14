; Indexed jump table branching by opcode (1..3) in R12
.section .rodata
op_add: .asciz "add"
op_sub: .asciz "sub"
op_mul: .asciz "mul"
opcode_table:
    .word L1, L2, L3

.section .text
.global dispatch_opcode
dispatch_opcode:
    dec.w r12                  ; 1-based -> 0-based index
    rla.w r12                  ; scale by 2 bytes per word
    mov.w opcode_table(r12), r0 ; computed jump directly into PC
L1: mov.w #op_add, r12
    ret
L2: mov.w #op_sub, r12
    ret
L3: mov.w #op_mul, r12
    ret
