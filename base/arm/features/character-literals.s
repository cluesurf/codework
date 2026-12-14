.syntax unified
.global char_codes
char_codes:
    mov r0, #'A'        @ ASCII code point 65
    ldr r1, =0x03A9     @ Unicode scalar U+03A9 ('Ω')
    bx lr
