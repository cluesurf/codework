section .rodata
letter: dd 'A'
omega:  dd __utf32__('Ω')

section .text
global char_codes
char_codes:
    mov eax, [rel letter]
    mov edx, [rel omega]
    ret
