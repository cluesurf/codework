section .data
    tickCount dq 0

section .text
timerInterruptHandler:
    push rax
    push rcx
    push rdx
    inc qword ptr [rel tickCount]   ; increment volatile tick counter
    pop rdx
    pop rcx
    pop rax
    iretq                           ; hardware interrupt return
