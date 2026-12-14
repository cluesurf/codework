; Assemble and link natively: nasm -f elf64 hello.asm && ld hello.o -o hello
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
