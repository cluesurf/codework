OPTION CASEMAP:NONE

.data
score DWORD 10

.code
updateScore PROC
    mov eax, score
    add eax, 15
    mov score, eax              ; score becomes 25
    mov score, 40               ; score becomes 40
    mov eax, score
    ret                         ; returns 40
updateScore ENDP
END
