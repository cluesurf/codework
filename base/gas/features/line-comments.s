.text
.globl double_value
# Compute 2 * n for a 64-bit signed integer in %rdi
double_value:
    lea (%rdi,%rdi,1), %rax # multiply n by 2 and return in %rax
    ret
