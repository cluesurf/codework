; Raw 4-octet byte string: ASCII "PNG" + 0x0A
section .rodata
    magic db "PNG", 0x0A
    magic_len equ $ - magic

section .text
read_magic:
    mov eax, magic_len                  ; byte count = 4
    movzx ecx, byte ptr [rel magic]     ; 'P' (0x50)
    movzx edx, byte ptr [rel magic + 3] ; 0x0A
    ret
