%assign total 10 \
            + 20 \
            + 30

section .text
global continued_total
continued_total:
    mov rax, \
        total
    ret
