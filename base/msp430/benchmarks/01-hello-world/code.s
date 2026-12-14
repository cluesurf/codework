.section .rodata
hello_bytes:
    .ascii "Hello, world!\n"

.section .text
.globl hello_message
.type hello_message, @function
hello_message:
    mov.w #hello_bytes, r12
    mov.w #14, r13
    ret
.size hello_message, .-hello_message
