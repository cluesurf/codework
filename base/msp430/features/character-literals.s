; Bind single characters 'A' (65) and 'Ω' (U+03A9 = 937)
.section .rodata
letter:
    .byte 'A'
omega:
    .word 0x03A9

.section .text
.global char_codes
char_codes:
    mov.b &letter, r12         ; 65 (0x0041)
    mov.w &omega, r13          ; 937 (0x03A9)
    ret
