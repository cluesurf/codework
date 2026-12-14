.section .data
cleanup_count:
    .quad 0

.section .text
.globl process
process:
    xorq %rax, %rax
    testq %rdi, %rdi
    jz .Lcleanup
    testq %rsi, %rsi
    jz .Lcleanup
    movq $1, %rax
    jmp .Lcleanup
.Lcleanup:
    incq cleanup_count(%rip)
    ret
