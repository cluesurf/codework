.section .rodata
scores:
    .quad 10, 20
    .equ SCORES_LEN, (. - scores) / 8
meta_active:
    .quad 1

.text
.globl sum_with_sigils
sum_with_sigils:
    mov $2, %rax
    add $SCORES_LEN, %rax
    movq meta_active(%rip), %rcx
    ret
