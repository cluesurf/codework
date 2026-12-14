OPTION CASEMAP:NONE

bin_val EQU 101010b             ; binary 42
oct_val EQU 52o                 ; octal 42
hex_val EQU 2Ah                 ; hexadecimal 42

IF (bin_val NE oct_val) OR (oct_val NE hex_val)
    .ERR <radix literals must all equal 42>
ENDIF

.code
verifyRadixLiterals PROC
    mov eax, bin_val
    cmp eax, oct_val
    jne mismatch
    cmp eax, hex_val
    jne mismatch
    ret                         ; returns 42
mismatch:
    xor eax, eax
    ret
verifyRadixLiterals ENDP
END
