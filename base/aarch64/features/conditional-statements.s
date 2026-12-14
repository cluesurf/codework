.rodata
s_pos:  .asciz "pos"
s_zero: .asciz "zero"
s_neg:  .asciz "neg"
.text
.global record_sign
// record_sign(x0 = n, x1 = log_slot_ptr)
record_sign:
    cmp x0, #0
    b.gt .Lpos
    b.eq .Lzero
    adr x2, s_neg
    b .Lstore
.Lpos:
    adr x2, s_pos
    b .Lstore
.Lzero:
    adr x2, s_zero
.Lstore:
    str x2, [x1]
    ret
