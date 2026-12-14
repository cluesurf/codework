.section .rodata
hello_bytes:
    .ascii "Hello, world!\n"

.section .text
.globl hello_message
.type hello_message, #function
hello_message:
    save %sp, -176, %sp
    set hello_bytes, %i0
    mov 14, %i1
    ret
    restore
.size hello_message, .-hello_message
