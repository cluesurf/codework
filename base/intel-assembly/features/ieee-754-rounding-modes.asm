section .rodata
    one_f64   dq 1.0
    three_f64 dq 3.0

section .text
; Returns upward (xmm0) and downward (xmm1) rounded 1.0 / 3.0
rounded_thirds:
    sub rsp, 16
    stmxcsr dword ptr [rsp]         ; save original MXCSR
    mov eax, dword ptr [rsp]
    and eax, 0xFFFF9FFF             ; clear rounding control bits 13..14
    mov ecx, eax
    or  ecx, 0x00004000             ; round toward +Infinity
    mov dword ptr [rsp + 4], ecx
    ldmxcsr dword ptr [rsp + 4]
    movsd xmm0, qword ptr [rel one_f64]
    divsd xmm0, qword ptr [rel three_f64]
    or  eax, 0x00002000             ; round toward -Infinity
    mov dword ptr [rsp + 4], eax
    ldmxcsr dword ptr [rsp + 4]
    movsd xmm1, qword ptr [rel one_f64]
    divsd xmm1, qword ptr [rel three_f64]
    ldmxcsr dword ptr [rsp]         ; restore original MXCSR
    add rsp, 16
    ret
