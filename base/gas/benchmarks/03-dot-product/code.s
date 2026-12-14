.section .text
.globl dot_product
.type dot_product, @function
dot_product:
    xorl %eax, %eax
    testq %rdx, %rdx
    jz .Ldone

    xorl %ecx, %ecx
.Ldot_loop:
    movq (%rdi,%rcx,8), %r8
    imulq (%rsi,%rcx,8), %r8
    addq %r8, %rax
    incq %rcx
    cmpq %rdx, %rcx
    jb .Ldot_loop

.Ldone:
    ret
.size dot_product, .-dot_product

.section .note.GNU-stack,"",@progbits
