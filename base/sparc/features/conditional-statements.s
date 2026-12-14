.section ".rodata"
s_pos:  .asciz "pos"
s_zero: .asciz "zero"
s_neg:  .asciz "neg"

.section ".text"
! record_sign(%o0 = n, %o1 = log_slot)
.global record_sign
record_sign:
    cmp %o0, 0
    bg 1f
    nop
    be 2f
    nop
    sethi %hi(s_neg), %o2
    ba 3f
    or %o2, %lo(s_neg), %o2
1:
    sethi %hi(s_pos), %o2
    ba 3f
    or %o2, %lo(s_pos), %o2
2:
    sethi %hi(s_zero), %o2
    or %o2, %lo(s_zero), %o2
3:
    retl
    st %o2, [%o1]
