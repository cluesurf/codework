BITS 64
section .bss
scratch: resb 4

section .text
global fill_and_sum
fill_and_sum:
    lea rdi, [rel scratch]
    mov byte [rdi], 1
    mov byte [rdi + 1], 2
    mov byte [rdi + 2], 3
    mov byte [rdi + 3], 4
    movzx eax, byte [rdi]
    movzx edx, byte [rdi + 1]
    add eax, edx
    movzx edx, byte [rdi + 2]
    add eax, edx
    movzx edx, byte [rdi + 3]
    add eax, edx
    ret
