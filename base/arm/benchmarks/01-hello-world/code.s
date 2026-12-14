.syntax unified
.arm

.section .rodata
hello_bytes:
    .ascii "Hello, world!\n"

.section .text
.globl hello_message
.type hello_message, %function
hello_message:
    ldr r0, =hello_bytes
    mov r1, #14
    bx lr
.size hello_message, .-hello_message
