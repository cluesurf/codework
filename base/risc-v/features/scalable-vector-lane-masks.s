.section .text
.globl masked_add_tail
# a0 = dest, a1 = src, a2 = count (e.g. 5)
masked_add_tail:
.Lloop:
    vsetvli t0, a2, e32, m1, ta, ma   # dynamically activates <= remaining lanes
    vle32.v v0, (a0)
    vle32.v v1, (a1)
    vadd.vv v0, v0, v1
    vse32.v v0, (a0)
    sub a2, a2, t0
    slli t0, t0, 2
    add a0, a0, t0
    add a1, a1, t0
    bnez a2, .Lloop
    ret
