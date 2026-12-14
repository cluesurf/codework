.section .rodata
hello_bytes:
    .ascii "Hello, world!\n"
    .set hello_length, . - hello_bytes

.section .text
.globl hello_message
.type hello_message, @function
hello_message:
    leaq hello_bytes(%rip), %rax
    movl $hello_length, %edx
    ret
.size hello_message, .-hello_message

.section .note.GNU-stack,"",@progbits
