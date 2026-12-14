format ELF64
public halvings

section '.text' executable
; rdi = unsigned n -> halves while n > 1, returns 0 immediately when n <= 1
halvings:
    xor eax, eax
.while:
    cmp rdi, 1
    jbe .done
    shr rdi, 1
    inc eax
    jmp .while
.done:
    ret
