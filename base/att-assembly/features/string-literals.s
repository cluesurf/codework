.section .rodata
greeting:
    .asciz "Hello, \"world\"\n"
    .equ greeting_len, . - greeting - 1

.section .text
.globl check_greeting_newline
check_greeting_newline:
    leaq greeting(%rip), %rsi
    movzbl greeting_len-1(%rsi), %eax
    cmpb $0x0A, %al
    sete %al
    movzbl %al, %eax
    ret
