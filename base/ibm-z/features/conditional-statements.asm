.section .rodata
s_pos:  .asciz "pos"
s_zero: .asciz "zero"
s_neg:  .asciz "neg"
.section .text
.globl record_sign
record_sign:
    cgijh %r2, 0, .Lpos
    cgijl %r2, 0, .Lneg
    larl %r4, s_zero
    j .Lstore
.Lpos:
    larl %r4, s_pos
    j .Lstore
.Lneg:
    larl %r4, s_neg
.Lstore:
    stg %r4, 0(%r3)
    br %r14
