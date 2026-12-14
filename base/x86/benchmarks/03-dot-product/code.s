.section .text
.globl dot_product
.type dot_product, @function
dot_product:
    pushl %ebx
    pushl %esi
    pushl %edi

    movl 16(%esp), %esi
    movl 20(%esp), %edi
    movl 24(%esp), %ecx
    xorl %eax, %eax
    testl %ecx, %ecx
    jz .Ldone

    xorl %edx, %edx
.Ldot_loop:
    movl (%esi,%edx,4), %ebx
    imull (%edi,%edx,4), %ebx
    addl %ebx, %eax
    incl %edx
    cmpl %ecx, %edx
    jb .Ldot_loop

.Ldone:
    popl %edi
    popl %esi
    popl %ebx
    ret
.size dot_product, .-dot_product
