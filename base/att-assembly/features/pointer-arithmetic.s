.section .data
values:
    .quad 10, 20, 30, 40

.section .text
.globl pointer_offset_demo
pointer_offset_demo:
    leaq values(%rip), %rdi     # ptr = &values[0]
    leaq 16(%rdi), %rsi         # ptr + 2 (2 * 8 bytes)
    movq (%rsi), %rax           # *(ptr + 2) == 30
    leaq 24(%rdi), %rdx         # ptr + 3
    subq %rdi, %rdx
    shrq $3, %rdx               # (ptr + 3) - ptr == 3 elements
    ret
