;redcode-94
; Labels and opcodes fold case identically
        ORG     start
TotalCount
        DAT     #0,     #0
start   add.b   #1,     totalcount
        ADD.B   #1,     TOTALCOUNT
        MOV.B   totalcount, output
output  DAT     #0,     #0
        END
