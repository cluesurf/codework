section .rodata
    one   dq 1.0
    three dq 3.0
section .text
round_bounds:
    sub esp, 8
    stmxcsr [esp]
    mov eax, [esp]
    and eax, ~0x6000
    or  eax, 0x4000         ; round toward +infinity
    mov [esp + 4], eax
    ldmxcsr [esp + 4]
    movsd xmm0, [one]
    divsd xmm0, [three]     ; upwardResult
    xor eax, 0x6000         ; switch to 0x2000 (-infinity)
    mov [esp + 4], eax
    ldmxcsr [esp + 4]
    movsd xmm1, [one]
    divsd xmm1, [three]     ; downwardResult
    ldmxcsr [esp]
    add esp, 8
    ucomisd xmm0, xmm1      ; upwardResult > downwardResult
    ret
