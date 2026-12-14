.text
.globl prefix_postfix_demo
prefix_postfix_demo:
    mov $5, %rcx
    mov %rcx, %rax
    inc %rcx
    inc %rcx
    mov %rcx, %rdx
    ret
