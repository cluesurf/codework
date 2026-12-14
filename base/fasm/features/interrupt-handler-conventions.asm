format ELF64
public timer_interrupt_handler

section '.data' writeable
tick_count dq 0

section '.text' executable
timer_interrupt_handler:
    push rax
    mov rax, qword [tick_count]
    inc rax
    mov qword [tick_count], rax
    pop rax
    iretq
