.section .rodata
msg:
    .ascii "Hello, Ada!\n"
    .equ msg_len, . - msg

.section .text
.globl _start
_start:
    movq $1, %rax
    movq $1, %rdi
    leaq msg(%rip), %rsi
    movq $msg_len, %rdx
    syscall
    movq $60, %rax
    xorq %rdi, %rdi
    syscall
