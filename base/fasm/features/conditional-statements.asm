format ELF64
public record_sign

section '.rodata'
str_pos  db 'pos', 0
str_zero db 'zero', 0
str_neg  db 'neg', 0

section '.text' executable
; rdi = n, rsi = const char **log_slot
record_sign:
    cmp rdi, 0
    jg .positive
    je .zero
    lea rax, [str_neg]
    jmp .store
.positive:
    lea rax, [str_pos]
    jmp .store
.zero:
    lea rax, [str_zero]
.store:
    mov qword [rsi], rax
    ret
