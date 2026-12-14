.section .text
.globl clamp_positive
clamp_positive:
    xorq %rax, %rax             # default result = 0
    testq %rdi, %rdi            # set flags from x
    cmovgq %rdi, %rax           # predicated move when x > 0 (no branch)
    ret
