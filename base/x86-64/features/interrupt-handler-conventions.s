section .bss
    tickCount resq 1

section .text
    global timerInterruptHandler

timerInterruptHandler:
    push rax
    push rcx
    push rdx
    inc qword [rel tickCount]
    pop rdx
    pop rcx
    pop rax
    iretq                       ; return from interrupt restoring flags and CS:RIP
