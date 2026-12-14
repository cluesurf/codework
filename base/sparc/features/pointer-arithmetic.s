.section ".rodata"
values:
    .word 10, 20, 30, 40

.section ".text"
.global pointer_offset_and_diff
pointer_offset_and_diff:
    sethi %hi(values), %o2
    or %o2, %lo(values), %o2
    add %o2, 8, %o3
    ld [%o3], %o0
    add %o2, 12, %o4
    sub %o4, %o2, %o1
    retl
    srl %o1, 2, %o1
