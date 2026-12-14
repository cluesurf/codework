section .bss
scratch: resb 4

section .text
global sum_scratch
sum_scratch:
    lea rdi, [rel scratch]
    mov byte [rdi + 0], 1
    mov byte [rdi + 1], 2
    mov byte [rdi + 2], 3
    mov byte [rdi + 3], 4
    movzx eax, byte [rdi + 0]
    movzx edx, byte [rdi + 1]
    add eax, edx
    movzx edx, byte [rdi + 2]
    add eax, edx
    movzx edx, byte [rdi + 3]
    add eax, edx
    ret
