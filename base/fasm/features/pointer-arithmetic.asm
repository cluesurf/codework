format ELF64
public walk_pointer

section '.rodata'
values dq 10, 20, 30, 40

section '.text' executable
walk_pointer:
    lea rdi, [values]               ; ptr = &values[0]
    lea rsi, [rdi + 2 * 8]          ; ptr + 2 elements
    mov rax, qword [rsi]            ; *(ptr + 2) -> 30
    lea rdx, [rdi + 3 * 8]          ; ptr + 3 elements
    sub rdx, rdi
    shr rdx, 3                      ; (ptr + 3) - ptr -> 3 elements
    ret
