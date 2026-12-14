.section .rodata
hello_bytes:
    .ascii "Hello, world!\n"

.section .text
.globl hello_message
.type hello_message, @function
hello_message:
    movl 4(%esp), %ecx
    movl $hello_bytes, (%ecx)
    movl $14, %eax
    ret
.size hello_message, .-hello_message
