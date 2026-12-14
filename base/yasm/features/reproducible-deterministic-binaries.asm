BITS 64
; Deterministic output with no embedded timestamps: yasm -f elf64 hello.asm
section .rodata
msg: db "Hello, Ada!", 10
msg_len equ $ - msg

section .text
global _start
_start:
    mov rax, 1
    mov rdi, 1
    lea rsi, [rel msg]
    mov rdx, msg_len
    syscall
    mov rax, 60
    xor rdi, rdi
    syscall
