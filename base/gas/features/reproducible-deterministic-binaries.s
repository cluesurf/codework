# Build deterministically: as --debug-prefix-map=.=/src hello.s -o hello.o && ld --build-id=none hello.o -o hello
.file "hello.s"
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
