BITS 64
total equ 10 \
        + 20 \
        + 30

section .text
global get_total
get_total:
    mov rax, total
    ret
