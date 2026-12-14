.set noreorder

.section .rodata
hello_bytes:
    .ascii "Hello, world!\n"

.section .text
.globl hello_message
.type hello_message, @function
hello_message:
    la $v0, hello_bytes
    li $v1, 14
    jr $ra
    nop
.size hello_message, .-hello_message
