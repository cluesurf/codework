.section .text
.globl sum_of_squares
sum_of_squares:
    xorq %rax, %rax             # accumulator = 0
    movq $1, %rcx               # i = 1
.Lnext:
    movq %rcx, %rdx
    imulq %rcx, %rdx            # i * i
    addq %rdx, %rax
    incq %rcx                   # step 1
    cmpq $5, %rcx
    jle .Lnext                  # inclusive 1..5 -> 55
    ret
