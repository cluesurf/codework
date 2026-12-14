OPTION CASEMAP:NONE

.data
count DWORD 0

; Assigning a mismatched literal triggers cataloged MASM error codes:
;   mov count, "abc"  -> error A2070: invalid instruction operands
;   mov eax, missing  -> error A2006: undefined symbol : missing
;   mov al, count     -> error A2022: instruction operands must be the same size

IF TYPE count NE 4
    .ERR <count must be a 4-byte DWORD>
ENDIF

.code
readCount PROC
    mov eax, count
    ret
readCount ENDP
END
