section .data
small:   db 127
size_i8  equ $ - small
port:    dw 65535
size_u16 equ $ - port
counter: dq 1000000000000
size_i64 equ $ - counter

section .text
global field_sizes
field_sizes:
    mov rax, size_i8
    mov rdx, size_u16
    mov rcx, size_i64
    ret
