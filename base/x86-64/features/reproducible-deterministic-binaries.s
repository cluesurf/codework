; Deterministic build (identical SHA-256 across paths and timestamps):
;   nasm -f elf64 hello.s -o hello.o && ld --build-id=none -o hello hello.o
section .rodata align=16
    msg db "Hello, Ada!", 10
    msg_len equ $ - msg

section .text align=16
    global _start

_start:
    mov eax, 1
    mov edi, 1
    lea rsi, [rel msg]
    mov edx, msg_len
    syscall
    mov eax, 60
    xor edi, edi
    syscall
