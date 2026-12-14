; Assemble and link: nasm -f elf32 hello.asm && ld -m elf_i386 hello.o -o hello
section .rodata
    msg db "Hello, Ada!", 10
    msg_len equ $ - msg

section .text
    global _start
_start:
    mov eax, 4          ; sys_write
    mov ebx, 1          ; stdout
    mov ecx, msg
    mov edx, msg_len
    int 0x80
    mov eax, 1          ; sys_exit
    xor ebx, ebx
    int 0x80
