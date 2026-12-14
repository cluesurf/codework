MAX_RETRIES equ 3

section .text
    global totalAttempts

; rdi = extra; returns MAX_RETRIES + extra (5 when extra = 2)
totalAttempts:
    lea rax, [rdi + MAX_RETRIES]
    ret
