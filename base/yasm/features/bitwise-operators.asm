BITS 64
section .text
global bitwise_demo
bitwise_demo:
    mov eax, 0b1100
    and eax, 0b1010
    mov ecx, 0b1100
    or  ecx, 0b1010
    mov edx, 0b1100
    xor edx, 0b1010
    mov esi, 0b1100
    not esi
    and esi, 0x0F
    ret
