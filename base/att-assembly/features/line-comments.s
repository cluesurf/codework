.section .text
.globl double_value
# Doubles the 64-bit integer passed in %rdi
double_value:
    movq %rdi, %rax
    shlq $1, %rax               # multiply n by 2 via left shift
    ret                         # return 2 * n in %rax
