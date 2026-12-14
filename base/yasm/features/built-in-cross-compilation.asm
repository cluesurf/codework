BITS 64
; Assemble for Linux: yasm -f elf64 -DLINUX hello.asm
; Assemble for macOS: yasm -f macho64 -DMACOS hello.asm
section .rodata
msg: db "Hello, Ada!", 10
msg_len equ $ - msg

section .text
%ifdef MACOS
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
