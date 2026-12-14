;redcode-94
; Every instruction stores two fixed-width integer fields (A and B)
        ORG     start
small   DAT     #1,     #127
port    DAT     #2,     #65535
counter DAT     #8,     #1000
start   MOV.F   small,  out1
        MOV.F   port,   out2
out1    DAT     #0,     #0
out2    DAT     #0,     #0
        END
