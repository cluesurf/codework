; Assemble and link directly to a standalone native x86-64 binary
section .rodata
    msg db "Hello, Ada!", 10
    msg_len equ $ - msg

section .text
    global _start

_start:
    mov rax, 1              ; sys_write
    mov rdi, 1              ; stdout
    lea rsi, [rel msg]
    mov rdx, msg_len
    syscall

    mov rax, 60             ; sys_exit
    xor rdi, rdi
    syscall
