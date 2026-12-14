# 3 << 2 = 12, -16 >> 2 (arith) = -4, -16 >>> 2 (logical 32-bit) = 1073741820
.globl shift_ops
shift_ops:
    li 3, 3
    slwi 4, 3, 2
    li 5, -16
    srawi 6, 5, 2
    srwi 7, 5, 2
    blr
