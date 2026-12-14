BITS 64
section .text
global sum_squares_1_to_5
sum_squares_1_to_5:
    xor rax, rax
    mov rcx, 1
.loop:
    mov rdx, rcx
    imul rdx, rcx
    add rax, rdx
    inc rcx
    cmp rcx, 5
    jle .loop
    ret
