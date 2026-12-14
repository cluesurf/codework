; Assemble and link standalone native ELF64 executable:
;   nasm -f elf64 hello.s && ld -o hello hello.o
section .rodata
    msg db "Hello, Ada!", 10
    msg_len equ $ - msg

section .text
    global _start

_start:
    mov eax, 1              ; sys_write
    mov edi, 1              ; stdout
    lea rsi, [rel msg]
    mov edx, msg_len
    syscall
    mov eax, 60             ; sys_exit
    xor edi, edi
    syscall
