.section .rodata
.balign 2
hello_bytes:
    .ascii "Hello, world!\n"

.section .text
.globl hello_message
.type hello_message, @function
hello_message:
    larl %r2, hello_bytes
    lghi %r3, 14
    br %r14
.size hello_message, .-hello_message
