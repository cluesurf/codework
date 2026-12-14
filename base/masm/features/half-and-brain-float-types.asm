OPTION CASEMAP:NONE

.const
half_a WORD 3E00h               ; IEEE-754 float16 1.5 (2 bytes)
half_b WORD 4080h               ; IEEE-754 float16 2.25 (2 bytes)

.code
; Adds two 16-bit half-precision floats via F16C -> 4380h (3.75).
addFloat16 PROC
    movzx eax, half_a
    movd xmm0, eax
    vcvtph2ps xmm0, xmm0
    movzx edx, half_b
    movd xmm1, edx
    vcvtph2ps xmm1, xmm1
    addss xmm0, xmm1
    vcvtps2ph xmm0, xmm0, 0
    movd eax, xmm0              ; 4380h = float16(3.75)
    mov edx, SIZEOF half_a      ; 2 bytes
    ret
addFloat16 ENDP
END
