.386
.model flat, c

.const
pos_str  BYTE "positive", 0
neg_str  BYTE "negative", 0
zero_str BYTE "zero", 0

.code
classifySign PROC n:SDWORD
    .IF n > 0
        mov eax, OFFSET pos_str
    .ELSEIF n < 0
        mov eax, OFFSET neg_str
    .ELSE
        mov eax, OFFSET zero_str
    .ENDIF
    ret
classifySign ENDP
END
