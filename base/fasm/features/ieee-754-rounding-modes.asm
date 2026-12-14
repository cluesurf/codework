format ELF64
public compare_rounding_bounds

section '.rodata' align 8
one   dq 1.0
three dq 3.0

section '.text' executable
compare_rounding_bounds:
    sub rsp, 8
    stmxcsr dword [rsp]
    mov ecx, dword [rsp]
    and ecx, 0xFFFF9FFF             ; clear MXCSR rounding control bits
    mov edx, ecx
    or  edx, 0x4000                 ; round toward +Infinity
    mov dword [rsp + 4], edx
    ldmxcsr dword [rsp + 4]
    movsd xmm0, qword [one]
    divsd xmm0, qword [three]
    or  ecx, 0x2000                 ; round toward -Infinity
    mov dword [rsp + 4], ecx
    ldmxcsr dword [rsp + 4]
    movsd xmm1, qword [one]
    divsd xmm1, qword [three]
    ldmxcsr dword [rsp]             ; restore original MXCSR
    ucomisd xmm0, xmm1
    seta al                         ; 1 when upwardResult > downwardResult
    movzx eax, al
    add rsp, 8
    ret
