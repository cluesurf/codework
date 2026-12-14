.att_syntax

.section .rodata
hello_bytes:
    .ascii "Hello, world!\n"

.section .text
.globl hello_message
.type hello_message, @function
hello_message:
    leaq hello_bytes(%rip), %rax
    movl $14, %edx
    retq
.size hello_message, .-hello_message
