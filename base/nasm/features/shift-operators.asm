section .text
global shift_ops
shift_ops:
    mov eax, 3
    shl eax, 2
    mov edx, -16
    sar edx, 2
    mov ecx, -16
    shr ecx, 2
    ret
