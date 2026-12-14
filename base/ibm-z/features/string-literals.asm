.section .rodata
greeting:
    .asciz "Hello, \"world\"\n"
    .equ greeting_len, . - greeting - 1
.section .text
.globl checkGreetingEnd
checkGreetingEnd:
    larl %r1, greeting
    llgc %r2, greeting_len-1(%r1)  # Load trailing LF (0x0A)
    br %r14
