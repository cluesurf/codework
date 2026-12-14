! Sum non-zero elements with SPARC V9 prefetch and predict-taken (,pt) hint
.global sum_non_zero
sum_non_zero:
    clr %o2
1:
    cmp %o1, 0
    ble,pn %icc, 2f
    nop
    prefetch [%o0 + 32], #n_reads
    ld [%o0], %o3
    cmp %o3, 0
    be,pn %icc, 3f
    add %o0, 4, %o0
    add %o2, %o3, %o2
3:
    ba,pt %icc, 1b
    sub %o1, 1, %o1
2:
    retl
    mov %o2, %o0
