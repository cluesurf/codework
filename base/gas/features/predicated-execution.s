.text
.globl clamp_positive
clamp_positive:
    xor %eax, %eax
    test %rdi, %rdi
    cmovg %rdi, %rax
    ret
