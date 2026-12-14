.section .text
.globl sum_non_zero
sum_non_zero:
    xorq %rax, %rax
    xorq %rcx, %rcx
.Lloop:
    cmpq %rsi, %rcx
    jge .Ldone
    prefetcht0 64(%rdi,%rcx,8)  # prefetch items[i + 8] into L1
    movq (%rdi,%rcx,8), %rdx
    testq %rdx, %rdx
    jz .Lskip                   # cold branch; non-zero stays fall-through
    addq %rdx, %rax
.Lskip:
    incq %rcx
    jmp .Lloop
.Ldone:
    ret
