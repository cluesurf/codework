section .rodata
    magic db "PNG", 0x0A
    magic_len equ $ - magic

section .text
inspect_magic:
    mov eax, magic_len          ; 4 bytes
    movzx ecx, byte [magic + 0] ; 'P' (0x50)
    movzx edx, byte [magic + 3] ; 0x0A
    ret
