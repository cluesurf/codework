.section .bss
tick_count:
    .quad 0

.section .text
.globl timer_interrupt_handler
timer_interrupt_handler:
    pushq %rax
    pushq %rcx
    pushq %rdx
    incq tick_count(%rip)
    popq %rdx
    popq %rcx
    popq %rax
    iretq
