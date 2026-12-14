.section .text
.extern malloc
.extern free
.globl sum_and_free
sum_and_free:
    pushq %rbx                  # 16-byte stack alignment
    movq $32, %rdi              # allocate 4 * 8 bytes
    call malloc@PLT
    movq $5, (%rax)
    movq $10, 8(%rax)
    movq $15, 16(%rax)
    movq $20, 24(%rax)
    movq (%rax), %rbx
    addq 8(%rax), %rbx
    addq 16(%rax), %rbx
    addq 24(%rax), %rbx         # sum = 50
    movq %rax, %rdi
    call free@PLT               # release heap block
    xorq %rdi, %rdi             # set pointer to null
    movq %rbx, %rax
    popq %rbx
    ret
