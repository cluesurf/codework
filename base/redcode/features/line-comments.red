;redcode-94
; Full-line comment declaring doubleValue(n)
        ORG     doubleValue
input   DAT     #0,     #6      ; input n = 6
result  DAT     #0,     #0
doubleValue
        MOV.B   input,  result  ; copy n
        ADD.B   input,  result  ; multiply n by 2
        DAT     #0,     #0      ; halt with result = 12
        END
