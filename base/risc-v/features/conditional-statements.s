.section .rodata
str_pos:  .asciz "pos"
str_zero: .asciz "zero"
str_neg:  .asciz "neg"

.section .text
.globl record_sign
record_sign:
    bgtz a0, .Lpos
    beqz a0, .Lzero
    la t0, str_neg
    j .Lstore
.Lpos:
    la t0, str_pos
    j .Lstore
.Lzero:
    la t0, str_zero
.Lstore:
    sd t0, 0(a1)
    ret
