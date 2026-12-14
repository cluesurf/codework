# Null-terminated string literal with escaped quotes and newline
.section .rodata
.globl greeting
greeting:
    .asciz "Hello, \"world\"\n"

.section .text
.globl get_greeting
get_greeting:
    lis 3, greeting@ha
    addi 3, 3, greeting@l
    blr
