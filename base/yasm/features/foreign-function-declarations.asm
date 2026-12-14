BITS 64
extern abs
section .text
global abs_pair_sum
abs_pair_sum:
    push rbx
    mov edi, -42
    call abs
    mov ebx, eax
    mov edi, 17
    call abs
    add eax, ebx
    pop rbx
    ret
