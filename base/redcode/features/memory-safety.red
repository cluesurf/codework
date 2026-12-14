;redcode-94
; All arena addresses wrap modulo CORESIZE inside the isolated VM ring
        ORG     start
vec     DAT     #0,     #4
        DAT     #0,     #8
        DAT     #0,     #12
sum     DAT     #0,     #0
start   ADD.B   vec,    sum
        ADD.B   vec+1,  sum
        ADD.B   vec+2,  sum     ; sum = 24
        MOV.B   #20,    vec     ; safe in-bounds mutation
        DAT     #0,     #0
        END
