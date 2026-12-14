.section .text
.globl write_through_pointer
write_through_pointer:
    pushq %rbp
    movq %rsp, %rbp
    subq $16, %rsp
    movq $10, -8(%rbp)          # local count = 10
    leaq -8(%rbp), %rcx         # raw pointer ptr = &count
    movq $25, (%rcx)            # *ptr = 25
    movq -8(%rbp), %rax         # read back count (25)
    leave
    ret
