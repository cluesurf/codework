# Cross-assemble: x86_64-linux-gnu-as hello.s or aarch64-linux-gnu-as hello.s
.section .rodata
msg:
    .ascii "Hello, Ada!\n"
    msg_len = . - msg
.text
.globl _start
_start:
.ifdef __aarch64__
    mov x0, #1
    adrp x1, msg
    add x1, x1, :lo12:msg
    mov x2, #msg_len
    mov x8, #64
    svc #0
    mov x0, #0
    mov x8, #93
    svc #0
.else
    mov $1, %rax
    mov $1, %rdi
    lea msg(%rip), %rsi
    mov $msg_len, %rdx
    syscall
    mov $60, %rax
    xor %rdi, %rdi
    syscall
.endif
