format ELF64
public shift_operations

section '.text' executable
shift_operations:
    mov eax, 3
    shl eax, 2                      ; 12 (logical left shift)
    mov ecx, -16
    sar ecx, 2                      ; -4 (arithmetic right shift)
    mov edx, -16
    shr edx, 2                      ; 1073741820 (logical unsigned right shift)
    ret
