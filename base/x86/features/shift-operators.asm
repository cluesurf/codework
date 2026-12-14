shift_ops:
    mov eax, 3
    shl eax, 2              ; 12
    mov ebx, -16
    sar ebx, 2              ; -4 (sign-preserving)
    mov ecx, -16
    shr ecx, 2              ; 1073741820 (zero-filling)
    ret
