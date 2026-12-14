.set noreorder
.section .rodata
greeting:
    .asciiz "Hello, \"world\"\n"

.section .text
.globl greeting_last_char
greeting_last_char:
    la $v0, greeting
    lbu $v1, 14($v0)       # trailing '\n' (0x0A)
    jr $ra
    nop
