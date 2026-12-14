OPTION CASEMAP:NONE

.data
counter DWORD 5

.code
; Postfix (before = 5, counter = 6) then prefix (after = 7, counter = 7).
demoIncrement PROC
    mov eax, counter            ; before = counter++ (5)
    inc counter                 ; counter becomes 6
    inc counter                 ; ++counter becomes 7
    mov edx, counter            ; after = 7
    mov r8d, counter            ; final counter = 7
    ret
demoIncrement ENDP
END
