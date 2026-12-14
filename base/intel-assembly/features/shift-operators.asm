; Left shift, arithmetic right shift (sar), and logical right shift (shr)
shift_ops:
    mov eax, 3
    shl eax, 2                      ; 3 << 2 => 12
    mov ecx, -16
    sar ecx, 2                      ; arithmetic -16 >> 2 => -4
    mov edx, -16
    shr edx, 2                      ; logical 32-bit >>> 2 => 1073741820
    ret
