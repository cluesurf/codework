OPTION CASEMAP:NONE

.const
one_val   REAL8 1.0
three_val REAL8 3.0

.code
; Computes 1.0/3.0 rounded down vs rounded up via MXCSR; returns 1 if up > down.
compareRoundingModes PROC
    sub rsp, 16
    stmxcsr dword ptr [rsp]
    mov eax, dword ptr [rsp]
    and eax, NOT 6000h          ; clear RC bits 13..14
    mov edx, eax
    or  edx, 2000h              ; round toward -Infinity
    mov dword ptr [rsp + 4], edx
    ldmxcsr dword ptr [rsp + 4]
    movsd xmm0, one_val
    divsd xmm0, three_val       ; downwardResult
    or  eax, 4000h              ; round toward +Infinity
    mov dword ptr [rsp + 4], eax
    ldmxcsr dword ptr [rsp + 4]
    movsd xmm1, one_val
    divsd xmm1, three_val       ; upwardResult
    ldmxcsr dword ptr [rsp]     ; restore original MXCSR
    ucomisd xmm1, xmm0
    seta al                     ; 1 when upwardResult > downwardResult
    movzx eax, al
    add rsp, 16
    ret
compareRoundingModes ENDP
END
