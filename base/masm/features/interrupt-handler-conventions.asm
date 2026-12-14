OPTION CASEMAP:NONE

.data
tickCount QWORD 0

.code
; Preserves all volatile registers and exits via hardware IRETQ.
timerInterruptHandler PROC
    push rax
    push rcx
    push rdx
    push r8
    push r9
    push r10
    push r11
    lock inc qword ptr [tickCount]
    pop r11
    pop r10
    pop r9
    pop r8
    pop rdx
    pop rcx
    pop rax
    iretq
timerInterruptHandler ENDP
END
