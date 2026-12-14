.section .text
.globl saturating_u8
saturating_u8:
    vsetivli zero, 1, e8, m1, ta, ma
    li t0, 250
    vmv.v.x v0, t0
    li t1, 20
    vsaddu.vx v1, v0, t1        # 250 +| 20 -> 255
    vmv.x.s a0, v1
    andi a0, a0, 0xFF
    li t0, 5
    vmv.v.x v0, t0
    li t1, 12
    vssubu.vx v2, v0, t1        # 5 -| 12 -> 0
    vmv.x.s a1, v2
    andi a1, a1, 0xFF
    ret
