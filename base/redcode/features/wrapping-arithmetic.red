;redcode-94
        ORG     start
sum8    DAT     #0,     #250
diff8   DAT     #0,     #2
start   ADD.B   #10,    sum8
        MOD.B   #256,   sum8    ; (250 + 10) mod 256 = 4
        ADD.B   #256,   diff8
        SUB.B   #5,     diff8
        MOD.B   #256,   diff8   ; (2 - 5) mod 256 = 253
        DAT     #0,     #0
        END
