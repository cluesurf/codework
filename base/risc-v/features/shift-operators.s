.section .text
.globl shift_ops
shift_ops:
    li t0, 3
    slli a0, t0, 2        # 3 << 2 == 12
    li t1, -16
    sraiw a1, t1, 2       # arithmetic right shift -> -4
    srliw a2, t1, 2       # logical 32-bit unsigned right shift -> 1073741820
    ret
