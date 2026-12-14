;redcode-94
        ORG     start
idx     DAT     #0,     #5
sq      DAT     #0,     #0
total   DAT     #0,     #0
start   MOV.B   idx,    sq
        MUL.B   idx,    sq
        ADD.B   sq,     total
        DJN.B   start,  idx     ; loop i = 5..1 -> total = 55
        DAT     #0,     #0
        END
