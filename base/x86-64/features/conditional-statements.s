section .rodata
    s_pos  db "pos", 0
    s_zero db "zero", 0
    s_neg  db "neg", 0

section .text
    global record_sign

; rdi = int64_t n, rsi = const char **log_slot
record_sign:
    cmp rdi, 0
    jg .positive
    je .zero
    lea rax, [rel s_neg]
    jmp .store
.positive:
    lea rax, [rel s_pos]
    jmp .store
.zero:
    lea rax, [rel s_zero]
.store:
    mov [rsi], rax
    ret
