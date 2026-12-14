; Cross-assemble from one host: nasm -f elf64 hello.asm or nasm -f macho64 hello.asm
section .rodata
msg: db "Hello, Ada!", 10
msg_len equ $ - msg

section .text
%ifidn __OUTPUT_FORMAT__, macho64
global _main
_main:
    mov rax, 0x2000004
    mov rdi, 1
    lea rsi, [rel msg]
    mov rdx, msg_len
    syscall
    xor eax, eax
    ret
%else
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
%endif
