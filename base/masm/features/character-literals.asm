OPTION CASEMAP:NONE

.const
letter BYTE 'A'                 ; ASCII scalar 65
omega  WORD 03A9h               ; Unicode scalar U+03A9 (937)

.code
letterCodePoint PROC
    movzx eax, letter           ; returns 65
    ret
letterCodePoint ENDP

omegaCodePoint PROC
    movzx eax, omega            ; returns 937
    ret
omegaCodePoint ENDP
END
