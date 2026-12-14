.intel_syntax noprefix

.section .rodata
hello_bytes:
    .ascii "Hello, world!\n"

.section .text
.globl hello_message
.type hello_message, @function
hello_message:
    lea rax, [rip + hello_bytes]
    mov edx, 14
    ret
.size hello_message, .-hello_message
