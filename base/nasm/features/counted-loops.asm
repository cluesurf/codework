section .text
global sum_squares
sum_squares:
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
