; Intel assembly uses infix operators in compile-time expressions
; and runtime divides(a, b): returns 1 if b % a == 0, else 0
DIVIDES_3_12 equ ((12 mod 3) eq 0)

; rdi = a (3), rsi = b (12) -> eax = 1
divides:
    mov rax, rsi
    cqo
    idiv rdi                        ; rdx = b % a
    test rdx, rdx
    sete al
    movzx eax, al
    ret
