section .rodata
one:   dq 1.0
three: dq 3.0

section .text
global rounding_bounds
rounding_bounds:
    sub rsp, 8
    stmxcsr [rsp]
    mov eax, [rsp]
    and eax, 0xFFFF9FFF
    mov edx, eax
    or  edx, 0x00004000
    mov [rsp + 4], edx
    ldmxcsr [rsp + 4]
    movsd xmm0, [rel one]
    divsd xmm0, [rel three]
    or  eax, 0x00002000
    mov [rsp + 4], eax
    ldmxcsr [rsp + 4]
    movsd xmm1, [rel one]
    divsd xmm1, [rel three]
    ldmxcsr [rsp]
    ucomisd xmm0, xmm1
    seta al
    add rsp, 8
    ret
