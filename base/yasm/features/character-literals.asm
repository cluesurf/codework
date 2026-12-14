BITS 64
section .text
global char_codes
char_codes:
    mov eax, 'A'
    mov edx, 0x03A9
    ret
