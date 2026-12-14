.extern malloc
.extern free

.text
.globl sum_and_free
sum_and_free:
    push %rbx
    push %r12
    mov $32, %rdi
    call malloc@PLT
    mov %rax, %r12
    movq $5, 0(%r12)
    movq $10, 8(%r12)
    movq $15, 16(%r12)
    movq $20, 24(%r12)
    movq 0(%r12), %rbx
    addq 8(%r12), %rbx
    addq 16(%r12), %rbx
    addq 24(%r12), %rbx
    mov %r12, %rdi
    call free@PLT
    xor %r12, %r12
    mov %rbx, %rax
    pop %r12
    pop %rbx
    ret
