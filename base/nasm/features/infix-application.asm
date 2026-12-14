THREE_DIVIDES_TWELVE equ ((12 % 3) == 0)

section .text
global divides
divides:
    xor rdx, rdx
    mov rax, rsi
    div rdi
    test rdx, rdx
    setz al
    movzx eax, al
    ret
