section .rodata
    one   dq 1.0
    three dq 3.0

section .text
    global round_one_third

; Stores 1.0/3.0 rounded toward +Inf in [rdi] and toward -Inf in [rsi]
round_one_third:
    sub rsp, 16
    stmxcsr [rsp]
    mov eax, [rsp]
    and eax, ~0x6000
    or  eax, 0x4000             ; MXCSR RC = +Infinity
    mov [rsp + 4], eax
    ldmxcsr [rsp + 4]
    movsd xmm0, [rel one]
    divsd xmm0, [rel three]
    movsd [rdi], xmm0
    mov eax, [rsp]
    and eax, ~0x6000
    or  eax, 0x2000             ; MXCSR RC = -Infinity
    mov [rsp + 4], eax
    ldmxcsr [rsp + 4]
    movsd xmm1, [rel one]
    divsd xmm1, [rel three]
    movsd [rsi], xmm1
    ldmxcsr [rsp]
    add rsp, 16
    ret
