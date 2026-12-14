BITS 64
section .rodata
magic: db 'P', 'N', 'G', 0x0A
magic_len equ $ - magic

section .text
global get_magic_len
get_magic_len:
    mov eax, magic_len
    movzx edx, byte [rel magic + 3]
    ret
