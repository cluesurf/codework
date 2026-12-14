.arch armv8-a+sve
.text
.globl masked_add_tail
masked_add_tail:
    mov x3, #0
.Lloop:
    whilelt p0.s, x3, x2
    b.none .Ldone
    ld1w {z0.s}, p0/z, [x0, x3, lsl #2]
    ld1w {z1.s}, p0/z, [x1, x3, lsl #2]
    add z0.s, p0/m, z0.s, z1.s
    st1w {z0.s}, p0, [x0, x3, lsl #2]
    incw x3
    b .Lloop
.Ldone:
    ret
