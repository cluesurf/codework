format ELF64
public inspect_magic

section '.rodata'
magic     db 'PNG', 0x0A
magic_len = $ - magic

section '.text' executable
inspect_magic:
    mov eax, magic_len              ; 4 raw octets
    movzx ecx, byte [magic]         ; 0x50 ('P')
    movzx edx, byte [magic + 3]     ; 0x0A
    ret
