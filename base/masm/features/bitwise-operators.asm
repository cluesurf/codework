OPTION CASEMAP:NONE

maskA EQU 1100b
maskB EQU 1010b

.code
; Computes AND (8), OR (14), XOR (6), and 4-bit masked NOT (3).
demoBitwise PROC
    mov eax, maskA
    and eax, maskB              ; eax = 1000b (8)
    mov edx, maskA
    or  edx, maskB              ; edx = 1110b (14)
    mov r8d, maskA
    xor r8d, maskB              ; r8d = 0110b (6)
    mov r9d, maskA
    not r9d
    and r9d, 0Fh                ; r9d = 0011b (3)
    ret
demoBitwise ENDP
END
