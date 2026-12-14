section .rodata
    values dq 10, 20, 30, 40

section .text
pointer_math:
    lea rdi, [rel values]           ; ptr = &values[0]
    lea rsi, [rdi + 2*8]            ; ptr + 2 (scaled by 8-byte element)
    mov rax, qword ptr [rsi]        ; *(ptr + 2) => 30
    lea rcx, [rdi + 3*8]            ; ptr + 3
    sub rcx, rdi                    ; byte offset = 24
    shr rcx, 3                      ; element difference => 3
    mov rdx, rcx
    ret
