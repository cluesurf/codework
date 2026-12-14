; record_sign(R12 = n, R13 = log_ptr) writes "pos", "zero", or "neg"
.section .rodata
s_pos:  .asciz "pos"
s_zero: .asciz "zero"
s_neg:  .asciz "neg"

.section .text
.global record_sign
record_sign:
    cmp.w #0, r12
    jl is_neg
    jeq is_zero
    mov.w #s_pos, 0(r13)
    ret
is_zero:
    mov.w #s_zero, 0(r13)
    ret
is_neg:
    mov.w #s_neg, 0(r13)
    ret
