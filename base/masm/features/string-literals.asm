OPTION CASEMAP:NONE

.const
greeting     BYTE 'Hello, "world"', 0Ah, 0
greeting_len EQU ($ - greeting - 1)

.code
getGreeting PROC
    lea rax, greeting           ; pointer to Hello, "world" + LF
    mov edx, greeting_len       ; length = 15 bytes
    ret
getGreeting ENDP
END
