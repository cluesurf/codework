.section .rodata
hello_bytes:
    .ascii "Hello, world!\n"

.section .text
.globl hello_message
.type hello_message, %function
hello_message:
    adrp x0, hello_bytes
    add x0, x0, :lo12:hello_bytes
    mov x1, #14
    ret
.size hello_message, .-hello_message
