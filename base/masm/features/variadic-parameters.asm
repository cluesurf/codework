OPTION CASEMAP:NONE

SUM_ALL MACRO values:VARARG
    xor eax, eax
    FOR item, <values>
        add eax, item
    ENDM
ENDM

.code
sumFour PROC
    SUM_ALL 1, 2, 3, 4          ; expands to 10
    ret
sumFour ENDP

sumEmpty PROC
    SUM_ALL                     ; expands to 0
    ret
sumEmpty ENDP
END
