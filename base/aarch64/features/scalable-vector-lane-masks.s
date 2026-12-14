.arch armv8.2-a+sve
.text
.global masked_add_tail
// masked_add_tail(x0 = dest, x1 = src, x2 = count)
masked_add_tail:
    mov x3, #0
    whilelt p0.s, x3, x2
.Lloop:
    ld1w z0.s, p0/z, [x0, x3, lsl #2]
    ld1w z1.s, p0/z, [x1, x3, lsl #2]
    add z0.s, p0/m, z0.s, z1.s
    st1w z0.s, p0, [x0, x3, lsl #2]
    incw x3
    whilelt p0.s, x3, x2
    b.first .Lloop
    ret
