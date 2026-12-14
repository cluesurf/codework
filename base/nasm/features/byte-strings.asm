section .rodata
magic: db "PNG", 0x0A
magic_len equ $ - magic

section .text
global inspect_magic
inspect_magic:
    mov rax, magic_len
    movzx edx, byte [rel magic + 3]
    ret
