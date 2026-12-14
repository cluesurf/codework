.section .rodata
hello_bytes:
    .ascii "Hello, world!\n"

.section .text
.globl hello_message
.type hello_message, @function
hello_message:
    la a0, hello_bytes
    li a1, 14
    ret
.size hello_message, .-hello_message
