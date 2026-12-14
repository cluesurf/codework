BITS 64
section .text
global shift_demo
shift_demo:
    mov eax, 3
    shl eax, 2
    mov ecx, -16
    sar ecx, 2
    mov edx, -16
    shr edx, 2
    ret
