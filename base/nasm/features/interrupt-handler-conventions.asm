section .data
tick_count: dq 0

section .text
global timer_interrupt_handler
timer_interrupt_handler:
    push rax
    push rcx
    push rdx
    inc qword [rel tick_count]
    pop rdx
    pop rcx
    pop rax
    iretq
