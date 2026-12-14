! 3 << 2 = 12, -16 >> 2 (arith) = -4, -16 >>> 2 (logical 32-bit) = 1073741820
.global shift_ops
shift_ops:
    mov 3, %o0
    sll %o0, 2, %o1
    mov -16, %o2
    sra %o2, 2, %o3
    retl
    srl %o2, 2, %o4
