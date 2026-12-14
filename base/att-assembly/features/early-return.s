.section .text
.globl first_even
first_even:
    xorq %rcx, %rcx
.Lloop:
    cmpq %rsi, %rcx
    jge .Lnot_found
    movq (%rdi,%rcx,8), %rax
    testq $1, %rax
    jz .Ldone                   # return immediately on first even element
    incq %rcx
    jmp .Lloop
.Lnot_found:
    movq $-1, %rax
.Ldone:
    ret
