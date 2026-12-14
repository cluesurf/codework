section .data
    tick_count dd 0

section .text
timer_interrupt_handler:
    pushad                  ; save all general-purpose registers
    inc dword [tick_count]
    popad
    iretd                   ; return from 32-bit interrupt
