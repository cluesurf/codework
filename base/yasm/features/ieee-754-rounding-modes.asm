BITS 64
section .rodata
one_f64:   dq 1.0
three_f64: dq 3.0

section .text
global round_up_minus_down
round_up_minus_down:
    sub rsp, 8
    stmxcsr [rsp]
    mov eax, [rsp]
    and eax, ~0x6000
    or  eax, 0x4000
    mov [rsp + 4], eax
    ldmxcsr [rsp + 4]
    movsd xmm0, [rel one_f64]
    divsd xmm0, [rel three_f64]
    and eax, ~0x6000
    or  eax, 0x2000
    mov [rsp + 4], eax
    ldmxcsr [rsp + 4]
    movsd xmm1, [rel one_f64]
    divsd xmm1, [rel three_f64]
    ldmxcsr [rsp]
    subsd xmm0, xmm1
    add rsp, 8
    ret
