.abiversion 2

.section .rodata
hello_bytes:
    .ascii "Hello, world!\n"

.section .text
.globl hello_message
.type hello_message, @function
hello_message:
    lis 3, hello_bytes@highest
    ori 3, 3, hello_bytes@higher
    sldi 3, 3, 32
    oris 3, 3, hello_bytes@h
    ori 3, 3, hello_bytes@l
    li 4, 14
    blr
.size hello_message, .-hello_message
