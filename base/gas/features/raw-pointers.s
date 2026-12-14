.text
.globl write_through_pointer
write_through_pointer:
    sub $16, %rsp
    movq $10, 0(%rsp)
    lea 0(%rsp), %rdi
    movq $25, (%rdi)
    movq 0(%rsp), %rax
    add $16, %rsp
    ret
