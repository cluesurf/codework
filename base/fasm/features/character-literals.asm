format ELF64
public char_code_points

LETTER_SCALAR = 'A'
OMEGA_SCALAR  = 0x03A9              ; Unicode scalar U+03A9 ('Ω')

section '.rodata'
letter dd LETTER_SCALAR
omega  dd OMEGA_SCALAR

section '.text' executable
char_code_points:
    mov eax, dword [letter]         ; 65
    mov edx, dword [omega]          ; 937
    ret
