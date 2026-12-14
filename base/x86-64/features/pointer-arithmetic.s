section .rodata
    values dq 10, 20, 30, 40

section .text
    global pointer_math

; Returns *(ptr + 2) = 30 in rax and (ptr + 3) - ptr = 3 in rdx
pointer_math:
    lea rdi, [rel values]       ; ptr = &values[0]
    lea rsi, [rdi + 2*8]        ; ptr + 2 elements
    mov rax, [rsi]              ; *(ptr + 2) -> 30
    lea rdx, [rdi + 3*8]        ; ptr + 3 elements
    sub rdx, rdi                ; byte delta = 24
    shr rdx, 3                  ; divide by sizeof(int64) -> 3
    ret
