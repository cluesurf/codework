.bss
.balign 8
tick_count:
    .skip 8

.text
.globl timer_interrupt_handler
timer_interrupt_handler:
    push %rax
    push %rcx
    push %rdx
    lock incq tick_count(%rip)
    pop %rdx
    pop %rcx
    pop %rax
    iretq
