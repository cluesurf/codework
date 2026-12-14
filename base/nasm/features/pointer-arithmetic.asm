section .data
values: dq 10, 20, 30, 40

section .text
global pointer_math
pointer_math:
    lea rdi, [rel values]
    mov rax, [rdi + 2*8]
    lea rdx, [rdi + 3*8]
    sub rdx, rdi
    shr rdx, 3
    ret
