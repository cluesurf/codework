.386
.model flat, c

.const
str_pos  BYTE "pos", 0
str_zero BYTE "zero", 0
str_neg  BYTE "neg", 0

.code
record_sign PROC n:SDWORD, log_slot:PTR DWORD
    mov ecx, log_slot
    .IF n > 0
        mov dword ptr [ecx], OFFSET str_pos
    .ELSEIF n == 0
        mov dword ptr [ecx], OFFSET str_zero
    .ELSE
        mov dword ptr [ecx], OFFSET str_neg
    .ENDIF
    ret
record_sign ENDP
END
