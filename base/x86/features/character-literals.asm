section .rodata
    letter db 'A'       ; ASCII scalar 65
    omega  dd 0x03A9    ; Unicode scalar U+03A9 (937)

section .text
read_chars:
    movzx eax, byte [letter]
    mov edx, dword [omega]
    ret
