.section .tbss,"awT",@nobits
.balign 8
tls_counter:
    .space 8

.section .text
.globl increment_tls
increment_tls:
    movq %rdi, %rcx             # repeat count (3 for thread A, 7 for thread B)
.Linc:
    testq %rcx, %rcx
    jz .Ldone
    addq $1, %fs:tls_counter@TPOFF
    decq %rcx
    jmp .Linc
.Ldone:
    movq %fs:tls_counter@TPOFF, %rax
    ret
