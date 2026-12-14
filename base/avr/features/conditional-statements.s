; Classify signed byte n (r24) and write label pointer to *log (r23:r22)
.global record_sign
record_sign:
    movw r26, r22
    tst r24
    breq .Lzero
    brmi .Lneg
    ldi r18, lo8(s_pos)
    rjmp .Lstore
.Lzero:
    ldi r18, lo8(s_zero)
    rjmp .Lstore
.Lneg:
    ldi r18, lo8(s_neg)
.Lstore:
    st  X, r18
    ret
.section .rodata
s_pos:  .asciz "pos"
s_zero: .asciz "zero"
s_neg:  .asciz "neg"
