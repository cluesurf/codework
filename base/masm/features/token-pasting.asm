OPTION CASEMAP:NONE

DECLARE_COUNTER MACRO suffix
    counter_&suffix DWORD 0
ENDM

.data
DECLARE_COUNTER hits            ; pastes into counter_hits DWORD 0

.code
bumpHits PROC
    inc counter_hits
    mov eax, counter_hits       ; returns 1
    ret
bumpHits ENDP
END
