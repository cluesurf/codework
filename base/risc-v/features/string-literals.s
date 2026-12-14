.section .rodata
greeting:
    .asciz "Hello, \"world\"\n"

.section .text
.globl greeting_last_char
greeting_last_char:
    la a0, greeting
    lbu a1, 14(a0)        # reads trailing '\n' (0x0A)
    ret
