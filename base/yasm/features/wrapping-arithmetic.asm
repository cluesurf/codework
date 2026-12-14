BITS 64
section .text
global wrapping_u8
wrapping_u8:
    mov al, 250
    add al, 10
    mov dl, 2
    sub dl, 5
    movzx eax, al
    movzx edx, dl
    ret
