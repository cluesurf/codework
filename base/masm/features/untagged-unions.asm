OPTION CASEMAP:NONE

FloatBits UNION
    f    REAL4 ?
    bits DWORD ?
FloatBits ENDS

.data
sample FloatBits <1.0>

.code
; Returns IEEE-754 bit pattern 3F800000h in eax and SIZEOF (4) in edx.
readFloatBits PROC
    mov eax, sample.bits
    mov edx, SIZEOF FloatBits
    ret
readFloatBits ENDP
END
