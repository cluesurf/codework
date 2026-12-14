.section .rodata
values:
    .quad 10, 20, 30, 40

.text
.globl pointer_offset_demo
pointer_offset_demo:
    lea values(%rip), %rdi
    lea 16(%rdi), %rsi
    movq (%rsi), %rax
    lea 24(%rdi), %rcx
    sub %rdi, %rcx
    shr $3, %rcx
    ret
