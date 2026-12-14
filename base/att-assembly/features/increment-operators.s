.section .text
.globl increment_demo
increment_demo:
    movq $5, %rcx               # counter = 5
    movq %rcx, %rax             # before = counter (5)
    incq %rcx                   # counter++ -> 6
    incq %rcx                   # ++counter -> 7
    movq %rcx, %rdx             # after = 7, counter in %rcx = 7
    ret
