# Build static binary with zero shared libraries: as hello.s -o hello.o && ld -static hello.o -o hello
.section .rodata
msg:
    .ascii "Hello, Ada!\n"
    msg_len = . - msg
.text
.globl _start
_start:
    mov $1, %rax
    mov $1, %rdi
    lea msg(%rip), %rsi
    mov $msg_len, %rdx
    syscall
    mov $60, %rax
    xor %rdi, %rdi
    syscall
