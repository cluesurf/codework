section .rodata
    s_pos  db "pos", 0
    s_zero db "zero", 0
    s_neg  db "neg", 0

section .text
; rdi = n, rsi = char **log
record_sign:
    cmp rdi, 0
    jg .positive
    jl .negative
    lea rax, [rel s_zero]
    jmp .store
.positive:
    lea rax, [rel s_pos]
    jmp .store
.negative:
    lea rax, [rel s_neg]
.store:
    mov qword ptr [rsi], rax
    ret
