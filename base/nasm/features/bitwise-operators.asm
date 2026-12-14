MASK_A equ 0b1100
MASK_B equ 0b1010

section .text
global bitwise_ops
bitwise_ops:
    mov rax, MASK_A
    and rax, MASK_B
    mov rdx, MASK_A
    or  rdx, MASK_B
    mov rcx, MASK_A
    xor rcx, MASK_B
    mov r8,  MASK_A
    not r8
    and r8,  0x0F
    ret
